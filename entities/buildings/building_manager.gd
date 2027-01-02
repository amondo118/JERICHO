extends Node
class_name BuildingManager

const building_catalog = preload("uid://dwssip0h8dbxf")

@onready var world: Node2D = $"../../World"

var controllers: Dictionary[StringName, BuildingController] = {}

signal give_task(kin: KinController)
signal inventory_changed(res:ResourceType,amount:int)

signal building_added(target_id: String)
signal building_removed(target_id: String)
signal building_changed(target_id: String)



func add_building(data: BuildingData, pos: Vector2) -> BuildingController:
	var c := BuildingController.new(data, pos)
	%World.add_child(c.view)
	c.init()
	c.give_task.connect(func( k): give_task.emit(k))
	c.change.connect(func(bid): building_changed.emit(bid))
	controllers[c.get_id()] = c
	building_added.emit(c.get_id())
	c.model.inventory.changed.connect(func(r,a): inventory_changed.emit(r,a); building_changed.emit(c.get_id()))

	return c

func on_tick() -> void:
	for c in controllers.values():
		c.on_tick()

func get_model(bid:StringName) -> Building:
	var c = get_controller(bid)
	return c.model if c else null
	
func get_controller(bid:StringName) -> BuildingController:
	return controllers.get(bid)

func get_view(bid:StringName) -> Node2D:
	var c = get_controller(bid)
	return c.view if c else null

func assign_kin(bid:StringName, kin: KinController) -> bool:
	var c =get_controller(bid)
	return c.model.workplace.assign_kin(kin) if c.get_category()==BuildingData.Category.WORK else c.model.home.assign_kin(kin)

	

func remove_building(bid:StringName) -> void:
	var c = get_controller(bid)
	if c != null:
		c.view.queue_free()
		controllers.erase(bid)
		building_removed.emit(bid)


func build(data: BuildingData, pos: Vector2) -> void:
	add_building(data, pos)

func get_building_info(bid:StringName):
	var c = get_controller(bid)
	if c != null:
		return c.get_info()
	return null

func get_building_name(bid:StringName):
	var c = get_controller(bid)
	if c != null:
		return c.get_name()
	return ""
