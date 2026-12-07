class_name BuildingController


signal give_task(building: Building, kin: KinController)
signal change(target_id: String)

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

func can_assign_kin() -> bool:
	return model.assigned_kin.size() < model.data.max_kin

func assign_kin(kin: KinController) -> bool:
	if can_assign_kin() and kin not in model.assigned_kin:
		model.add_kin(kin)
		change.emit(id)
		give_task.emit(kin)
		return true
	return false

func get_category() -> BuildingData.Category:
	return model.data.category
	
func get_marker():
	return view.position + model.data.marker_offset

func on_tick():
	pass

func get_name():
	return model.get_display_name()

func get_info():
	return {"id":id,"name":model.get_display_name(),"icon":model.get_building_icon(),
	"kin_label":"Workers " if model.get_category()==BuildingData.Category.WORK else "Residents: ",
	"kin_count":String.num_int64(model.assigned_kin.size()),"job":model.get_job_title(),"inventory":model.inventory.get_inventory_string()}
