class_name Building
extends Entity


var assigned_kin: Array[KinController] = []
var data: BuildingData


func _init(data_: BuildingData, position_:Vector2) -> void:
	super(position_, "b")
	inventory = Inventory.new(id, data_.starting_inventory, data_.max_storage)
	data = data_
	position = position_


func get_id() -> StringName:
	return data.id

func get_category() -> BuildingData.Category:
	return data.category

func get_display_name() -> StringName:
	return data.display_name

func add_kin(kin: KinController):
	if kin not in assigned_kin:
		assigned_kin.append(kin)

func gather(target: NaturalResource) -> Array[Task]:
	var task_queue: Array[Task] = [
		Task.go_to(target.marker),
		Task.get_from(target.inventory, target.resource, 1),
		Task.go_to(position+data.marker_offset),
		Task.deposit_to(inventory, target.resource, 1),
	]
	return task_queue
	

func get_marker() -> Vector2:
	return position + data.marker_offset

func get_building_icon() -> Texture:
	return data.icon

func get_job_title() -> StringName:
	return data.job_title
