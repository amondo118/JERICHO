extends Control
@onready var registry: Node = $"../../Managers/Registry"


@onready var items_panel: Control = $ItemsPanel
@onready var loging: RichTextLabel =$LeftBar/Log
@onready var t: Timer = $"t"
@onready var log: Label = $TopBar/HBoxContainer/Log/VBoxContainer/Label
@onready var stone: Label = $TopBar/HBoxContainer/Stone/VBoxContainer/Label
@onready var reed: Label = $TopBar/HBoxContainer/Reed/VBoxContainer/Label
@onready var firewood: Label = $TopBar/HBoxContainer/Firewood/VBoxContainer/Label
@onready var select_panel: SelectionPanel = $SelectPanel



var previous:String
var counter : int = 1
var items_panel_opened: bool = false


signal assign_kin_to(target_id: String)



func _ready() -> void:
	pass

func log_message(to_print : String):
	if previous ==to_print:
		counter+=1
		to_print=(to_print+" ("+String.num_int64(counter)+")\n")
		
	else:
		previous = to_print
		to_print=(to_print+"\n")
		counter=1
	print(to_print)
	loging.append_text(to_print)
	t.start()

func _on_t_timeout() -> void:
	if loging.get_paragraph_count() > 0:
		loging.remove_paragraph(0)

func _on_resource_changed(res:ResourceType, amount:int):
	match res.id:
		"log":
			log.text = String.num_int64(log.text.to_int()+amount)
	
		"stone":
			stone.text = String.num_int64(stone.text.to_int()+amount)
	
		"reed":
			reed.text = String.num_int64(reed.text.to_int()+amount)
		"firewood":
			firewood.text = String.num_int64(firewood.text.to_int()+amount)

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
		if items_panel_opened:
			items_panel.update_items_data(registry.get_items(id))
	elif id.begins_with("k"):
		log_message("New kin joined: "+ registry.get_info(id).get("name"))
		if items_panel_opened:
			items_panel.update_items_data(registry.get_items(id))

func _on_registry_changed(id: String) -> void:
	if items_panel_opened == true:
		if id.begins_with("b"):
			items_panel.update_items_data(registry.get_items("b"))
		elif id.begins_with("k"):
			items_panel.update_items_data(registry.get_items("k"))

func _on_registry_removed(id: String) -> void:
	pass

func _on_items_panel_closed() -> void:
	items_panel_opened = false

func _on_items_panel_opened(current_tab) -> void:
	items_panel_opened = true
	if current_tab=="b":
		items_panel.update_items_data(registry.get_items(current_tab))
	elif current_tab == "k":
		items_panel.update_items_data(registry.get_items(current_tab))

func _on_tab_changed(current_tab):
	if current_tab=="b":
		items_panel.update_items_data(registry.get_items(current_tab))
	elif current_tab == "k":
		items_panel.update_items_data(registry.get_items(current_tab))
