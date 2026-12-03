extends Control
@onready var registry: Node = %Registry


@onready var entity_list: Control = %EntityListPanel

@onready var log_count: Label = $TopBar/HBoxContainer/Log/VBoxContainer/Label
@onready var stone_count: Label = $TopBar/HBoxContainer/Stone/VBoxContainer/Label
@onready var reed_count: Label = $TopBar/HBoxContainer/Reed/VBoxContainer/Label
@onready var firewood_count: Label = $TopBar/HBoxContainer/Firewood/VBoxContainer/Label
@onready var select_panel: SelectionPanel = %SelectPanel

@onready var building_card_panel: HBoxContainer = %BuildingCardPanel



var last_message:String
var repeat_count : int = 1
var entity_list_opened: bool = false


signal assign_kin_to(target_id: String)
signal select_from_ui(id:String)

func load_bootstrap(bootstrap:BootstrapData):
	
	building_card_panel.load_cards(bootstrap.building_ress)


func _on_resource_changed(resource_type:ResourceType, amount:int):
	match resource_type.id:
		"log":
			log_count.text = String.num_int64(log_count.text.to_int()+amount)
	
		"stone":
			stone_count.text = String.num_int64(stone_count.text.to_int()+amount)
	
		"reed":
			reed_count.text = String.num_int64(reed_count.text.to_int()+amount)
		"firewood":
			firewood_count.text = String.num_int64(firewood_count.text.to_int()+amount)

func _on_selected():
	select_panel.visible = true

func _on_deselected():
	select_panel.visible = false

func _on_assign_kin_button() -> void:
	assign_kin_to.emit(select_panel.selected_id)

func _on_selection_exit_button_down() -> void:
	_on_deselected()


func _on_entity_list_closed() -> void:
	entity_list_opened = false

func _on_entity_list_opened(current_tab) -> void:
	entity_list_opened = true
	
