extends Node


@onready var world: Node2D = $"../../World"


var state = 0

var controllers: Array[KinController]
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
	var kin = KinController.new(world,controllers.size())
	kin.need_work.connect(func(k): need_work.emit(k))
	kin.selection_updated.connect(func(k): kin_changed.emit(k))
	kin.model.inventory.changed.connect(func(r,a): inventory_changed.emit(r,a))
	controllers.append(kin)
	unemployed.append(kin.id)
	homeless.append(kin.id)
	kin_added.emit(kin.id)


func get_kin(id_):
	if id_!=null:
		return controllers[Entity.id_number(id_)]



func on_tick():#ticker
	tick_kin()
	
func get_unassigned_list(building_type: String)->Array:
	return unemployed if building_type=="work" else homeless
	
func get_unassigned(building_type):
	var arr = unemployed if building_type=="work" else homeless
	if arr.size()>0:
		return arr.front()
	return ""
	
func assign_kin(kin:String,building:String,type:String,marker:Vector2)->bool:
	var arr = unemployed if type=="work" else homeless
	if kin in arr:
		arr.pop_at(arr.find(kin))
		get_kin(kin).assign_building(building,type,marker)
		return true
	return false

func work_kin(kin,queue):
	kin.work_queue(queue)


func tick_kin():
	for npc in controllers:
		npc.tick()


func _on_timer_temp_timeout() -> void:
	#change state of kin
	pass


func _on_managers_on_tick() -> void:
	tick_kin()

func get_kin_info(id_):
	var kin = get_kin(id_)
	if kin!=null:
		return kin.select_info()
	return null

func get_kin_item(bid:StringName):
	var c = get_kin(bid)
	if c != null:
		return c.get_card()
	return null
