extends Node
@onready var building_manager = $"../BuildingManager"
@onready var kin_manager = $"../KinManager"

var infos: Dictionary = {}
var ids: Array[String]=[]



signal added(id:String)
signal removed(id:String)
signal changed(id:String)
signal list_changed()


func _on_register(id: String) -> void:
	var temp = {}
	match Entity.id_prefix(id):
		"b":
			temp = building_manager.get_building_info(id)
			
		"k":
			temp = kin_manager.get_kin_info(id)
			temp["home"] = building_manager.get_building_name(temp["home"])
			temp["work"] = building_manager.get_building_name(temp["work"])
		_:
			return
	if infos.has(id):
		if infos[id]==temp:
			infos.erase(id)
			removed.emit(id)
			list_changed.emit()
		else:
			infos[id]=temp.duplicate()
			changed.emit(id)
	else:
		infos[id]=temp.duplicate()	
		ids.append(id)
		added.emit(id)
		list_changed.emit()
	


func get_list(prefix:String)->Array:
	var list = []
	for i in ids:
		if Entity.id_prefix(i)==prefix:
			list.append(i)
	return list


func get_info(id: String,needed:Array=[]) -> Dictionary:
	var out = {"id":id}
	var temp=infos.get(id,{})
	if needed ==[]:
		return temp
		
	for n in needed:
		out[n]=temp.get(n,"")
	return out
