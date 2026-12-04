extends Button


var data : BuildingData

signal build_button_down(building_data: BuildingData)


func init(b:BuildingData) -> void:
	icon = b.icon
	text = b.display_name
	data = b
	print(data.display_name)
	


func _on_button_down() -> void:
	build_button_down.emit(data)
