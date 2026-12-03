extends Button


var name_id : String

signal build_button_down(name_id:String)


func init(b:BuildingData) -> void:
	icon = b.icon
	text = b.display_name
	name_id = b.display_name
	print(name_id)
	


func _on_button_down() -> void:
	build_button_down.emit(name_id)
