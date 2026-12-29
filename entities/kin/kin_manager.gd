extends Node
class_name KinManager
const KIN = preload("uid://c5cja1iwxlrvd")

@onready var world: Node2D = $"../../World"


var state = 0

var controllers: Dictionary[StringName,KinController]
var unemployed: Array[String]
var homeless: Array[String]

signal need_work(kin:String)
signal kin_added(kin:String)
signal inventory_changed(res:ResourceType,amount:int)
signal kin_changed(target_id: String)
signal kin_removed(id:String)
func _ready():
	pass
	

func load_bootstrap(b:Resource):
	add_kin()

func _process(_delta):
	pass

func add_kin():
	var kin = KinController.new(KIN)
	controllers[kin.get_id()]=kin
	world.add_child(kin.view)
	kin.init()
	kin.need_work.connect(func(k): need_work.emit(k))
	kin.change.connect(func(k): kin_changed.emit(k))
	kin.model.inventory.changed.connect(func(r,a): inventory_changed.emit(r,a))
	unemployed.append(kin.get_id())
	homeless.append(kin.get_id())
	kin_added.emit(kin.get_id())
	

func get_controller(id_):
	if id_!="":
		return controllers[id_]

func _physics_process(_delta):
	pass
	
func on_tick():#ticker
	tick_kin()
	
func get_unassigned_list(building_type: BuildingData.Category)->Array:
	return unemployed if building_type==BuildingData.Category.WORK else homeless
	
func get_unassigned(building_type:BuildingData.Category):
	var arr = unemployed if building_type==BuildingData.Category.WORK else homeless
	if arr.size()>0:
		return arr.front()
	return ""
	
func assign_kin(kin:String,building:String,type:BuildingData.Category,marker:Vector2)->bool:
	var arr = unemployed if type==BuildingData.Category.WORK else homeless
	if kin in arr:
		
		arr.pop_at(arr.find(kin))
		
		return get_controller(kin).assign_building(building,type,marker)
		
	return false

func work_kin(kin,queue):
	kin.work_queue(queue)


func tick_kin():
	for npc in controllers:
		controllers[npc].tick()


func _on_timer_temp_timeout() -> void:
	#change state of kin
	pass


func _on_managers_on_tick() -> void:
	tick_kin()

func get_kin_info(id_):
	var kin = get_controller(id_)
	if kin!=null:
		return kin.get_info()
	return null
