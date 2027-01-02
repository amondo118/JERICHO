class_name Home extends Component

var assigned_kin: Array[KinController] = []



var position:Vector2
var data:BuildingData
var inventory:Inventory



func _init(entity_:StringName,inv:Inventory,pos:Vector2,data_:BuildingData) -> void:
	super(entity_)
	position=pos
	data=data_
	inventory=inv




func can_assign_kin() -> bool:
	return assigned_kin.size() < data.max_kin

func assign_kin(kin: KinController) -> bool:
	if can_assign_kin() and kin not in assigned_kin:
		if kin not in assigned_kin:
			assigned_kin.append(kin)
		change.emit(entity)

		return true
	return false
