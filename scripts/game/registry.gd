extends Node
@onready var building_manager = $"../BuildingManager"
@onready var kin_manager = $"../KinManager"

var buildings_info: Dictionary = {}
var kin_info: Dictionary = {}
var buildings_cards: Dictionary = {}
var kin_cards: Dictionary= {}

signal added(id:String)
signal removed(id:String)
signal changed(id:String)


func _on_building_added(id: String) -> void:
	buildings_info[id] = building_manager.get_building_info(id)
	buildings_cards[id] = building_manager.get_building_item(id)
	added.emit(id)


func _on_building_changed(id: String) -> void:
	buildings_info[id] = building_manager.get_building_info(id)
	buildings_cards[id] = building_manager.get_building_item(id)
	changed.emit(id)

func _on_building_removed(id: String) -> void:
	buildings_info.erase(id)
	buildings_cards.erase(id)
	removed.emit(id)

func _on_kin_added(id: String) -> void:
	kin_info[id] = kin_manager.get_kin_info(id)
	kin_cards[id] = kin_manager.get_kin_item(id)
	added.emit(id)
	print("added")

func get_info(id: String) -> Dictionary:
	if id.begins_with("b"):
		return buildings_info.get(id, {})
	elif id.begins_with("k"):
		return kin_info.get(id, {})
	else:
		return {}

func get_card(id:String)->Dictionary:
	if id.begins_with("b"):
		return buildings_cards.get(id, {})
	elif id.begins_with("k"):
		return kin_cards.get(id, {})
	return {}

func get_cards(current_tab)-> Dictionary:
	if current_tab=="b":
		return buildings_cards
	elif current_tab == "k":
		return kin_cards
	return {}

func _on_kin_update(id: String) -> void:
	kin_info[id] = kin_manager.get_kin_info(id)
	kin_cards[id] = kin_manager.get_kin_item(id)
	changed.emit(id)

func _on_removed_kin(id: String) -> void:
	pass # Replace with function body.
