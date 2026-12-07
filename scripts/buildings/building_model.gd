class_name Building
extends Entity


var assigned_kin: Array[KinController] = []
var data: BuildingData


func _init(building_data: BuildingData, position_: Vector2 = Vector2.ZERO,_id:StringName=""):
	super(building_data.starting_inventory.duplicate(),building_data.max_storage,position_,_id)
	data = building_data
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
	



func get_building_icon() -> Texture:
	return data.icon

func get_job_title() -> StringName:
	return data.job_title
