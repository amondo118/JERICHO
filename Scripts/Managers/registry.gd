extends Node
@onready var building_layer = $"../BuildingLayer"
@onready var kin_layer = $"../KinLayer"

var buildings_info: Dictionary = {}
var kin_info: Dictionary = {}
var buildings_items: Dictionary = {}
var kin_items: Dictionary= {}

signal added(id:String)
signal removed(id:String)
signal changed(id:String)


func _on_new_building(id: String) -> void:
	buildings_info[id] = building_layer.get_building_info(id)
	buildings_items[id] = building_layer.get_building_item(id)
	added.emit(id)


func _on_building_changed(id: String) -> void:
	buildings_info[id] = building_layer.get_building_info(id)
	buildings_items[id] = building_layer.get_building_item(id)
	changed.emit(id)

func _on_building_removed(id: String) -> void:
	buildings_info.erase(id)
	buildings_items.erase(id)
	removed.emit(id)

func _on_new_kin(id: String) -> void:
	kin_info[id] = kin_layer.get_kin_info(id)
	kin_items[id] = kin_layer.get_kin_item(id)
	added.emit(id)
	print("added")

func get_info(id: String) -> Dictionary:
	if id.begins_with("b"):
		return buildings_info.get(id, {})
	elif id.begins_with("k"):
		return kin_info.get(id, {})
	else:
		return {}

func get_item(id:String)->Dictionary:
	if id.begins_with("b"):
		return buildings_items.get(id, {})
	elif id.begins_with("k"):
		return kin_items.get(id, {})
	else:
		return {}

func get_items(current_tab):
	if current_tab=="b":
		return buildings_items
	elif current_tab == "k":
		return kin_items


func _on_kin_update(id: String) -> void:
	kin_info[id] = kin_layer.get_kin_info(id)
	kin_items[id] = kin_layer.get_kin_item(id)
	changed.emit(id)

func _on_removed_kin(id: String) -> void:
	pass # Replace with function body.
