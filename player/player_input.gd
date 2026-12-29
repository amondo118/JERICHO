extends Node2D

var selected_id := ""
var selected_building := ""
var selected_kin := ""
var build := false
var building_to_build :BuildingData
var build_footprint:Array[Vector2]

var mouse_query := PhysicsPointQueryParameters2D.new()

signal building_selected(target_id: String)
signal kin_selected(target_id: String)
signal deselect

const catalog = preload("uid://dwssip0h8dbxf")

signal build_at(data: BuildingData, pos: Vector2)

@onready var grid: Grid = %Grid
@onready var ghost: Sprite2D = %Ghost


const PICK_PRIORITY: Array[String] = ["Kin", "Buildings", "Resources", "Animals", "Ground"]

func _ready() -> void:
	mouse_query.collide_with_areas = true
	mouse_query.collide_with_bodies = true
	mouse_query.collision_mask = 1
	
	
	
func _physics_process(delta: float) -> void:
	if build==true:
		show_ghost_building()
		

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if select() == "" and build:
				build_at.emit(building_to_build, ghost.position)
				grid.place(build_footprint)
				build = false
				building_to_build=null
				ghost.hide()



func toggle_build(id: int) -> void:
	build = not build
	

func get_nodes_under_mouse() -> Array[Node]:
	mouse_query.position = get_global_mouse_position()
	var nodes: Array[Node] = []
	for result in get_world_2d().direct_space_state.intersect_point(mouse_query, 32):
		var node := result["collider"] as Node
		while node:
			nodes.append(node)
			node = node.get_parent()
	return nodes

func pick_under_mouse() -> Node:
	var nodes := get_nodes_under_mouse() 
	for g in PICK_PRIORITY:
		for node in nodes:
			if node.is_in_group(g):
				return node
	return null


func get_id(node: Node) -> String:
	if node != null and node.has_method("get_id"):
		return node.get_id()
	return ""

func select() -> String:
	var node := pick_under_mouse()
	selected_id = get_id(node)
	if selected_id == "":
		deselect.emit()
		return ""
	if node.is_in_group("Kin"):
		selected_kin = selected_id
		kin_selected.emit(selected_kin)
		return selected_kin
	if node.is_in_group("Buildings"):
		selected_building = selected_id
		building_selected.emit(selected_building)
		return selected_building
	return ""  


func _on_building_card_panel_build_building(building_data: BuildingData) -> void:
	if building_data == building_to_build:
		build = not build
		ghost.hide()
	else:
		build=true
		ghost.texture=building_data.icon
		ghost.show()
		building_to_build=building_data
		
func show_ghost_building():
	var p =get_global_mouse_position().snapped(grid.GRID_SIZE)
	build_footprint= grid.to_global_footprint(p,building_to_build.footprint)
	if not grid.is_occupied(build_footprint):
		ghost.position=p
	
	
	
