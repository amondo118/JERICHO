extends Control
@onready var close: PanelContainer = $Closed
@onready var open: PanelContainer = $Open
@onready var registry: Node = $"../../../Game/Registry"

@onready var kin: Button = $Open/MarginContainer/VBoxContainer/Menu/Kin
@onready var building: Button = $Open/MarginContainer/VBoxContainer/Menu/Building
@onready var exit: Button = $Open/MarginContainer/VBoxContainer/Menu/Exit
@onready var open_button: Button = $Closed/MarginContainer/Open
@onready var items: VBoxContainer = $Open/MarginContainer/VBoxContainer/ScrollContainer/List
@onready var scroll_container: ScrollContainer = $Open/MarginContainer/VBoxContainer/ScrollContainer

const ENTITY_CARD = preload("uid://cqhelp373ama7")



var items_list={}


var current_tab : String = "b"
var panel_open = false

signal opened(current_tab:String)
signal closed()
signal _on_select_from_list(id:String)



func _on_exit_button_down() -> void:
	open.hide()
	close.show()
	panel_open=false
	closed.emit()


func _on_open_button_down() -> void:
	close.hide()
	open.show()
	panel_open=true
	list_items()
	opened.emit(current_tab)

func _on_item_selected(idx:int):
	print(idx)

func list_items() -> void:
	clear()
	var list = registry.get_list(current_tab)
	for i in list:
		if i in items_list.keys():
			continue
		var info = registry.get_info(i,["icon","name"])
		var card = ENTITY_CARD.instantiate()
		card.init(info)
		card.entity_button_down.connect(func(id): _on_select_from_list.emit(id))
		items_list[i]=card
		items.add_child(card)
	list()
	
	
func _on_building_button_down() -> void:
	if current_tab == "k":
		current_tab = "b"
		list_items()

func _on_registry_changed():
	list_items()

func _on_kin_button_down() -> void:
	if current_tab == "b":
		current_tab = "k"
		list_items()
	


func clear():
	for i in items_list.keys():
		if Entity.id_prefix(i)!=current_tab:
			items_list[i].hide()
			print("hide: ",i)

func list():
	for i in items_list.keys():
		if Entity.id_prefix(i)==current_tab:
			items_list[i].show()
