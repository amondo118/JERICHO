extends Control
@onready var registry: Node = $"../../Game/Registry"


@onready var entity_list: Control = $EntityListPanel
@onready var message_log: RichTextLabel =$LeftBar/MessageLog
@onready var log_fade_timer: Timer =$LogFadeTimer
@onready var log_count: Label = $TopBar/HBoxContainer/Log/VBoxContainer/Label
@onready var stone_count: Label = $TopBar/HBoxContainer/Stone/VBoxContainer/Label
@onready var reed_count: Label = $TopBar/HBoxContainer/Reed/VBoxContainer/Label
@onready var firewood_count: Label = $TopBar/HBoxContainer/Firewood/VBoxContainer/Label
@onready var select_panel: SelectionPanel = $SelectPanel



var last_message:String
var repeat_count : int = 1
var entity_list_opened: bool = false


signal assign_kin_to(target_id: String)
signal select_from_ui(id:String)


func _ready() -> void:
	pass

func log_message(to_print : String):
	if last_message ==to_print:
		repeat_count+=1
		to_print=(to_print+" ("+String.num_int64(repeat_count)+")\n")
		
	else:
		last_message = to_print
		to_print=(to_print+"\n")
		repeat_count=1
	print(to_print)
	message_log.append_text(to_print)
	log_fade_timer.start()

func _on_t_timeout() -> void:
	if message_log.get_paragraph_count() > 0:
		message_log.remove_paragraph(0)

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

func _on_registry_added(id: String) -> void:
	if id.begins_with("b"):
		log_message("New building buidt: "+registry.get_info(id).get("name"))
		if entity_list_opened and registry.get_cards(id)!= null:
			entity_list.set_cards(registry.get_cards(id),"b")
	elif id.begins_with("k"):
		log_message("New kin joined: "+ registry.get_info(id).get("name"))
		if entity_list_opened  and registry.get_cards(id)!= null:
			entity_list.set_cards(registry.get_cards(id),"k")

func _on_registry_changed(id: String) -> void:
	if entity_list_opened == true:
		if id.begins_with("b"):
			entity_list.set_cards(registry.get_cards("b"),"b")
		elif id.begins_with("k"):
			entity_list.set_cards(registry.get_cards("k"),"k")

func _on_registry_removed(id: String) -> void:
	pass

func _on_entity_list_closed() -> void:
	entity_list_opened = false

func _on_entity_list_opened(current_tab) -> void:
	entity_list_opened = true
	if current_tab=="b":
		entity_list.set_cards(registry.get_cards(current_tab),"b")
	elif current_tab == "k":
		entity_list.set_cards(registry.get_cards(current_tab),"k")

func _on_tab_changed(current_tab):
	if current_tab=="b":
		entity_list.set_cards(registry.get_cards(current_tab),"b")
	elif current_tab == "k":
		entity_list.set_cards(registry.get_cards(current_tab),"k")
