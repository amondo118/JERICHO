class_name Building
extends Entity


var assigned_kin: Array[KinController] = []
var building_data: BuildingData


func _init(data: BuildingData, position_:Vector2) -> void:
	super(position_, Inventory.d2i(data.starting_inventory,data.max_storage), "b")
	building_data = data
	position = position_


func get_id() -> StringName:
	return building_data.id

func get_category() -> BuildingData.Category:
	return building_data.category

func get_display_name() -> StringName:
	return building_data.display_name

func add_kin(kin: KinController):
	if kin not in assigned_kin:
		assigned_kin.append(kin)

func gather(target: NaturalResource) -> Array[Task]:
	var task_queue: Array[Task] = [
		Task.go_to(target.marker),
		Task.get_from(target.inventory, target.resource, 1),
		Task.go_to(position+building_data.marker_offset),
		Task.deposit_to(inventory, target.resource, 1),
	]
	return task_queue
	

func get_marker() -> Vector2:
	return position + building_data.marker_offset

func get_building_icon() -> Texture:
	return building_data.icon

func get_job_title() -> StringName:
	return building_data.job_title
