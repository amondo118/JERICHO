extends Control
class_name HUD

@onready var registry: Node = %Registry


@onready var entity_list: Control = %EntityListPanel

@onready var log_count: Label = $TopBar/HBoxContainer/Log/VBoxContainer/Label
@onready var stone_count: Label = $TopBar/HBoxContainer/Stone/VBoxContainer/Label
@onready var reed_count: Label = $TopBar/HBoxContainer/Reed/VBoxContainer/Label
@onready var firewood_count: Label = $TopBar/HBoxContainer/Firewood/VBoxContainer/Label
@onready var select_panel: SelectionPanel = %SelectPanel

@onready var building_card_panel: HBoxContainer = %BuildingCardPanel


var entity_list_opened: bool = false


signal assign_kin_to(target_id: String)
signal select_from_ui(id:String)



func _on_resource_changed(resource_type: String, new_value: int) -> void:
	match resource_type:
		"logs":
			log_count.text = str(new_value)
		"stone":
			stone_count.text = str(new_value)
		"reeds":
			reed_count.text = str(new_value)
		"firewood":
			firewood_count.text = str(new_value)

func _on_selected():
	select_panel.visible = true

func _on_deselected():
	select_panel.visible = false


func _on_assign_kin_button() -> void:
	assign_kin_to.emit(select_panel.selected_id)




func _on_entity_list_closed() -> void:
	entity_list_opened = false

func _on_entity_list_opened(current_tab) -> void:
	entity_list_opened = true
	
