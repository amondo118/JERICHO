extends Node

const CAMP_DATA = preload("uid://cq34e63m64n36")
const LOGGINGCAMP_DATA = preload("uid://lc0mnouheex4")

@onready var world: Node2D = $"../../World"

var list := [CAMP_DATA, LOGGINGCAMP_DATA]   # index = build key - 1
var controllers: Array[BuildingController] = []
var to_build: BuildingData = null

signal give_task(building: Building, kin: KinController)
signal inventory_changed(res:ResourceType,amount:int)

signal building_added(target_id: String)
signal building_removed(target_id: String)
signal building_changed(target_id: String)

# --- like KinManager: bootstrap / add / tick ---
func load_bootstrap(b: Resource) -> void:
	add_building(CAMP_DATA, b.camp_pos)

func add_building(res: BuildingData, pos: Vector2) -> BuildingController:
	var c := BuildingController.new(res, pos, world,controllers.size())
	c.give_task.connect(func(b, k): give_task.emit(b, k))
	c.selection_updated.connect(func(bid): building_changed.emit(bid))
	controllers.append(c)
	building_added.emit(c.id)
	c.model.inventory.changed.connect(func(r,a): inventory_changed.emit(r,a); building_changed.emit(c.id))

	return c

func on_tick() -> void:
	for c in controllers:
		c.on_tick()

# --- like KinManager.get_unassigned / assign_kin ---
func get_model(bid:StringName) -> Building:
	if Entity.id_prefix(bid)=="b":
		var c=controllers[bid.substr(1).to_int()]
		return c.model
	return null
	
func get_controller(bid:StringName) -> BuildingController:
	if Entity.id_prefix(bid)=="b":
		var c=controllers[bid.substr(1).to_int()]
		return c
	return null

func get_view(bid:StringName) -> Node2D:
	if Entity.id_prefix(bid)=="b":
		var c=controllers[bid.substr(1).to_int()]
		return c.view
	return null

func assign_kin(bid:StringName, kin: KinController) -> bool:
	get_controller(bid).assign_kin(kin)

	return false

# --- build mode (signals from PlayerInput) ---
func _on_player_input_to_build(b: int) -> void:
	to_build = list[b - 1] if b > 0 else null

func _on_player_input_build_at(pos: Vector2) -> void:
	if to_build != null:
		add_building(to_build, pos)
		to_build = null

func get_building_info(bid:StringName):
	var c = get_controller(bid)
	if c != null:
		return c.select_info()
	return null

func get_building_name(bid:StringName):
	var c = get_controller(bid)
	if c != null:
		return c.get_name()
	return ""

func get_building_item(bid:StringName):
	var c = get_controller(bid)
	if c != null:
		return c.get_card()
	return null
