class_name BuildingController


signal give_task(building: Building, kin: KinController)
signal selection_updated(target_id: String)

var model: Building
var view: BuildingView
var id : StringName

func _init(data: BuildingData, pos: Vector2, world: Node2D,id_num:int) -> void:
	id ="b"+String.num_int64(id_num)
	model = Building.new(data, pos,id)
	view = data.scene.instantiate() as BuildingView
	view.position = pos
	view.id = id
	world.add_child(view)

func assign_kin(kin: KinController) -> bool:
	model.add_kin(kin)
	selection_updated.emit(id)
	if model.get_type() == "work":
		give_task.emit(model, kin)
		return true
	return false

func on_tick():
	pass

func get_name():
	return model.get_building_type()

func select_info():
	return {"id":id,"name":model.get_building_name(),"kin_label":"Workers " if model.get_type()=="work" else "Residents: ",
	"kin_count":model.assigned_kin.size(),"job":model.job_title,"inventory":model.inventory.get_inventory_string()}

func get_card():
	return {"id":id,"icon":model.get_building_icon(),"name":model.get_building_name(),"kin_count":model.assigned_kin.size()}
