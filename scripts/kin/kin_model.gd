class_name Kin
extends Entity


var name : String
var work_building : String
var work_marker:Vector2
var home_marker:Vector2
var home_building : String
var kin_data :KinData

var walk_component:Walk
var task_runner:TaskRunner

func _init(data:KinData,_position:Vector2=Vector2(0.0,0.0)):
	super(_position,"k")
	inventory = Inventory.new(id,data.starting_inventory,data.max_storage)
	name = data.names.pick_random()
	kin_data = data
	
func get_kin_icon():
	return kin_data.icon

func get_kin_name():
	return name
