extends Node
@onready var building_manager = $"../BuildingManager"
@onready var kin_manager = $"../KinManager"

var infos: Dictionary = {}




signal added(id:String)
signal removed(id:String)
signal changed(id:String)


func _on_register(id: String) -> void:
	var temp = {}
	match Entity.id_prefix(id):
		"b":
			temp = building_manager.get_building_info(id)
		"k":
			temp = kin_manager.get_kin_info(id)
		_:
			return
	if infos.has(id):
		if infos[id]==temp:
			infos.erase(id)
			removed.emit(id)
		else:
			infos[id]=temp.duplicate()
			changed.emit(id)
	else:
		infos[id]=temp.duplicate()	
		added.emit(id)


	
		






func get_info(id: String,needed:Array[String]=[]) -> Dictionary:
	var out = {}
	var temp=infos.get(id,{})
	for n in needed:
		out[n]=temp.get(n,"")
	return out
