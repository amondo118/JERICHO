extends Control
@onready var close: PanelContainer = $Closed
@onready var open: PanelContainer = $Open

@onready var kin: Button = $Open/MarginContainer/VBoxContainer/Menu/Kin
@onready var building: Button = $Open/MarginContainer/VBoxContainer/Menu/Building
@onready var exit: Button = $Open/MarginContainer/VBoxContainer/Menu/Exit
@onready var open_button: Button = $Closed/MarginContainer/Open
@onready var items: VBoxContainer = $Open/MarginContainer/VBoxContainer/Items

const ITEM_CARD = preload("uid://vohobuo0ikon")

var building_cards: Dictionary = {}
var kin_cards: Dictionary = {}
var current_tab : String = "b"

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
	opened.emit(current_tab)


func rebuild_cards() -> void:
	clear()
	if current_tab == "b":
		for item in building_cards.values():
			var card = ITEM_CARD.instantiate()
			items.add_child(card)
			card.set_card(item)
	elif current_tab=="k":
		for item in kin_cards.values():
			var card = ITEM_CARD.instantiate()
			items.add_child(card)
			card.set_card(item)


func _on_building_button_down() -> void:
	current_tab = "b"
	tab_changed.emit(current_tab)
	rebuild_cards()


func _on_kin_button_down() -> void:
	current_tab = "k"
	tab_changed.emit(current_tab)
	rebuild_cards()

func clear():
	for child in items.get_children():
		child.queue_free()

func set_cards(cards:Dictionary,tab:String):
	if current_tab =="b" and tab == current_tab and cards!={}:
		building_cards=cards.duplicate()
		rebuild_cards()
	elif current_tab=="k" and tab == current_tab and cards!={}:
		kin_cards=cards.duplicate()
		rebuild_cards()
