class_name Kin
extends Entity


var name : String
var work_building : String
var work_marker:Vector2
var home_marker:Vector2
var home_building : String
var kdata :KinData


#var priorities

func _init(name_:String,data:KinData,_id:StringName="",position_:Vector2=Vector2(0.0,0.0),):
	super(data.inventory.duplicate(),data.max_storage,position_,_id)
	name = name_
	kdata = data
	
func get_kin_icon():
	return kdata.icon

func get_kin_name():
	return name
