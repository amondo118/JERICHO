class_name BuildingController extends Node


@onready var grid: Grid = %Grid


signal give_task( kin: KinController)
signal change(target_id: String)

var model: Building
var view: BuildingView


func _init(data: BuildingData, pos: Vector2):
	model = Building.new(data,pos)
	view = data.scene.instantiate()
	view.position = pos
	view.id = model.id
	
func init():
	for c in model.data.components:
		match c:
			BuildingData.Components.WORKPLACE:
				model.workplace = WorkPlace.new(model.get_id(),model.inventory,model.position,model.data)
				model.workplace.give_task.connect(func(a):give_task.emit(a))
				model.workplace.change.connect(func(a): change.emit(a))
			BuildingData.Components.HOME:
				model.home = Home.new(model.get_id(),model.inventory,model.position,model.data)
				model.home.change.connect(func(a): change.emit(a))
	
	model.footprint = Footprint.new(model.get_id(),model.data.footprint,grid)
	print(model.footprint.to_global_footprint(model.position))

func get_category() -> BuildingData.Category:
	return model.data.category
	

func on_tick():
	model.position = view.position

func get_name():
	return model.get_display_name()



func get_info():
	match model.data.category:
		BuildingData.Category.WORK:
			return {"id":model.get_id(),"name":model.get_display_name(),"icon":model.get_building_icon(),
			"kin_label":"Workers ",
			"kin_count":String.num_int64(model.workplace.assigned_kin.size()),"job":model.workplace.get_job_title(),"inventory":model.inventory.get_inventory_string()}
		BuildingData.Category.HOME:
			return {"id":model.get_id(),"name":model.get_display_name(),"icon":model.get_building_icon(),
			"kin_label":"Residents ",
			"kin_count":String.num_int64(model.home.assigned_kin.size()),"job":"","inventory":model.inventory.get_inventory_string()}
func get_id():
	return model.get_id()

func get_marker():
	return model.get_marker()
