class_name BuildingController extends Node


@onready var grid: Grid = %Grid


signal give_task(building: Building, kin: KinController)
signal change(target_id: String)

var model: Building
var view: BuildingView
var workplace:WorkPlace
var home:Home
var footprint

func _init(data: BuildingData, pos: Vector2):
	model = Building.new(data,pos)
	view = data.scene.instantiate()
	view.position = pos
	view.id = model.id
	
func init():
	workplace = WorkPlace.new(model.get_id(),model.inventory,model.position,model.data)
	workplace.give_task.connect(func(a):give_task.emit(model,a))
	workplace.change.connect(func(a): change.emit(a))
	footprint = Footprint.new(model.get_id(),model.data.footprint,grid)
	print(footprint.to_global_footprint(model.position))

func get_category() -> BuildingData.Category:
	return model.data.category
	

func on_tick():
	model.position = view.position

func get_name():
	return model.get_display_name()

func get_info():
	return {"id":model.get_id(),"name":model.get_display_name(),"icon":model.get_building_icon(),
	"kin_label":"Workers " if model.get_category()==BuildingData.Category.WORK else "Residents: ",
	"kin_count":String.num_int64(workplace.assigned_kin.size()),"job":workplace.get_job_title(),"inventory":model.inventory.get_inventory_string()}

func get_id():
	return model.get_id()

func get_marker():
	return model.get_marker()
