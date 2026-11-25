extends PanelContainer
var icon : CompressedTexture2D
var display_name : String
var id : String
var count: int

@onready var texture_rect: TextureRect =$HBoxContainer/Icon
@onready var label: Label =$HBoxContainer/NameLabel
@onready var label_2: Label = $HBoxContainer/CountLabel

signal card_selected(item_id: String)


func set_card(item:Dictionary) -> void:
	icon = item["icon"]
	display_name = item["name"]
	id = item["id"]
	if item["id"].begins_with("b"):
		count = item["kin_count"]
		label_2.text = String.num_int64(count)
	else:
		label_2.text=""
	texture_rect.texture = icon
	label.text = display_name
	

func _on_item_panel_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		emit_signal("card_selected", id)
