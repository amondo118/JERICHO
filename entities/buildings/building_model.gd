class_name Building
extends Entity


var data: BuildingData

var workplace:WorkPlace
var home:Home
var footprint

func _init(data_: BuildingData, position_:Vector2) -> void:
	super(position_, "b")
	inventory = Inventory.new(id, data_.starting_inventory, data_.max_storage)
	data = data_
	position = position_



func get_category() -> BuildingData.Category:
	return data.category

func get_display_name() -> StringName:
	return data.display_name



func get_marker() -> Vector2:
	return position + data.marker_offset

func get_building_icon() -> Texture:
	return data.icon
