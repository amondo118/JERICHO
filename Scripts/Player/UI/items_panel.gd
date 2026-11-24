extends Control
@onready var close: PanelContainer = $Closed
@onready var open: PanelContainer = $Open

@onready var kin: Button = $Open/MarginContainer/VBoxContainer/Menu/Kin
@onready var building: Button = $Open/MarginContainer/VBoxContainer/Menu/Building
@onready var exit: Button = $Open/MarginContainer/VBoxContainer/Menu/Exit
@onready var open_button: Button = $Closed/MarginContainer/Open
@onready var items: VBoxContainer = $Open/MarginContainer/VBoxContainer/Items

const ITEM_CARD = preload("uid://vohobuo0ikon")

var building_items: Dictionary = {}
var kin_items: Dictionary = {}
var kin_or_building : String = "b"

signal opened(current_tab:String)
signal closed()
signal tab_changed(current_tab:String)




func _on_exit_button_down() -> void:
	open.hide()
	close.show()
	closed.emit()


func _on_open_button_down() -> void:
	close.hide()
	open.show()
	opened.emit(kin_or_building)


func update_items_panel() -> void:
	clear()
	if kin_or_building == "b":
		for item in building_items.values():
			var card = ITEM_CARD.instantiate()
			items.add_child(card)
			card.update_item(item)
	elif kin_or_building=="k":
		for item in kin_items.values():
			var card = ITEM_CARD.instantiate()
			items.add_child(card)
			card.update_item(item)


func _on_building_button_down() -> void:
	kin_or_building = "b"
	tab_changed.emit(kin_or_building)
	update_items_panel()


func _on_kin_button_down() -> void:
	kin_or_building = "k"
	tab_changed.emit(kin_or_building)
	update_items_panel()

func clear():
	for child in items.get_children():
		child.queue_free()

func update_items_data(itemms:Dictionary):
	if kin_or_building =="b":
		building_items=itemms.duplicate()
		update_items_panel()
	elif kin_or_building=="k":
		kin_items=itemms.duplicate()
		update_items_panel()
