extends PanelContainer
var icon : CompressedTexture2D
var Name : String
var id : String
var count: int

@onready var texture_rect: TextureRect = $HBoxContainer/TextureRect
@onready var label: Label = $HBoxContainer/Label
@onready var label_2: Label = $HBoxContainer/Label2

signal item_selected(item_id: String)


func update_item(item:Dictionary) -> void:
	icon = item["icon"]
	Name = item["name"]
	id = item["id"]
	if item["id"].begins_with("b"):
		count = item["kinCount"]
		label_2.text = String.num_int64(count)
	else:
		label_2.text=""
	texture_rect.texture = icon
	label.text = Name
	

func _on_item_panel_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		emit_signal("item_selected", id)
