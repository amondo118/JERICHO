extends Node
class_name SelectionManager

@onready var registry: Node = %Registry

var selected_id := ""
var selected_info := {}

signal selection_opened()
signal selection_changed(info:Dictionary)
signal selection_updated(info:Dictionary)
signal deselected()



func _on_selected(id:String):
	var temp=registry.get_info(id)
	if temp == {}:
		print("No info")
		return
	if selected_id =="" or selected_id!=id:
		selection_opened.emit()
		selected_id = id
		selected_info=temp
		selection_changed.emit(selected_info)
		print("Selected: "+id)

func _on_update(id:String):
	var temp=registry.get_info(id)
	if temp == {}:
		print("No info")
		return
	if selected_id==id:
		var update_info:={}
		update_info["id"]=id
		for i in temp.keys():
			if selected_info[i]!=temp[i]:
				update_info[i]=temp[i]
		selection_updated.emit(update_info)
		selected_info = temp
		print("Updated: ",id)
		return

func _on_deselect() -> void:
	selected_id = ""
	selected_info={}
	deselected.emit()



func _on_exit_selection() -> void:
	_on_deselect()


func _on_registry_added(id: String) -> void:
	pass # Replace with function body.


func _on_registry_changed(id: String) -> void:
	pass # Replace with function body.


func _on_registry_removed(id: String) -> void:
	pass # Replace with function body.
