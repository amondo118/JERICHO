class_name WorkPlace extends Component

var assigned_kin: Array[KinController] = []


signal give_task(kin: KinController)


var position:Vector2
var data:BuildingData
var inventory:Inventory

func _init(entity_:StringName,inv:Inventory,pos:Vector2,data_:BuildingData) -> void:
	super(entity_)
	position=pos
	data=data_
	inventory=inv

func gather(target: NaturalResource) -> Array[Task]:
	var task_queue: Array[Task] = [
		Task.go_to(target.marker),
		Task.get_from(target.inventory, target.resource, 1),
		Task.go_to(position+data.marker_offset),
		Task.deposit_to(inventory, target.resource, 1),
	]
	return task_queue
	
	
func get_job_title() -> StringName:
	return data.job_title


func can_assign_kin() -> bool:
	return assigned_kin.size() < data.max_kin

func assign_kin(kin: KinController) -> bool:
	if can_assign_kin() and kin not in assigned_kin:
		if kin not in assigned_kin:
			assigned_kin.append(kin)
		change.emit(entity)
		give_task.emit(kin)
		return true
	return false
