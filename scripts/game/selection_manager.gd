extends Node

var selected_id := ""

signal selection_opened()
signal selection_changed(info:Dictionary)
signal selection_updated(info:Dictionary)
signal deselected()



func _on_selected(id:String):
	if selected_id =="" or selected_id!=id:
		selection_opened.emit()
	var info = registry.get_info(id)
	if info == {}:
		return
	match Entity.id_prefix(id):
		"b":
			
		"k":
			pass


func _on_building_selected(target_id: String) -> void:
	if selected_id =="":
		selection_opened.emit()
	var info = building_manager.get_building_info(target_id)
	if info:
		selected_id = target_id
		selection_changed.emit(info)
		print("Selected building: "+target_id)

func _on_kin_selected(target_id: String) -> void:
	if selected_id =="":
		selection_opened.emit()
	var info = kin_manager.get_kin_info(target_id)
	if info:
		info["home"] = building_manager.get_building_name(info["home"])
		info["work"] = building_manager.get_building_name(info["work"])
		selected_id = target_id
		selection_changed.emit(info)
		print("Selected kin: "+target_id)

func _on_deselect() -> void:
	selected_id = ""
	deselected.emit()
	print("Deselected")


func _on_kin_update(target_id: String) -> void:
	if selected_id == target_id:
		var info = kin_manager.get_kin_info(target_id)
		if info:
			info["home"] = building_manager.get_building_name(info["home"])
			info["work"] = building_manager.get_building_name(info["work"])
			selection_updated.emit(info)
			print("Updated kin: "+target_id)

func _on_building_update(target_id: String) -> void:
	if selected_id == target_id:
		var info = building_manager.get_building_info(target_id)
		if info:
			selection_updated.emit(info)
			print("Updated building: "+target_id)


func _on_exit_selection() -> void:
	selected_id=""


func _on_registry_added(id: String) -> void:
	pass # Replace with function body.


func _on_registry_changed(id: String) -> void:
	pass # Replace with function body.


func _on_registry_removed(id: String) -> void:
	pass # Replace with function body.
