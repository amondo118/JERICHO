class_name KinController

const KIN_DATA = preload("uid://c5cja1iwxlrvd")



var view : CharacterBody2D
var model : Kin
var current_state: String = "idle"
var states:Array[String]=["idle","work","returning_home"]
var task_queue:Array[Task]=[]
var work_template: Array[Task] = []
var id : String

var current_task = null
var idle_tick = 0


signal need_work(kin:KinController)
signal change(kin_id:String)


func get_name():
	return model.name

func _init(view_layer: Node,id_num) -> void:
	id = ("k"+String.num_int64(id_num))
	model = Kin.new(KIN_DATA.names[randi_range(0,3)],KIN_DATA,id)
	view = KIN_DATA.scene.instantiate()
	view.position = model.position
	view.id = id
	view.connect("arrived",_on_view_arrived)
	view_layer.add_child(view)
	state_change("idle")
	
	
func state_change(state_to: String): 
	match state_to:
		"idle":
			pass
			
		"work":
			pass
		"returning_home":
			pass

	current_state = state_to
	print(current_state)

func work_queue(queue:Array[Task]):
	work_template = queue.duplicate()
	task_queue=queue.duplicate()
	state_change("work")

func do_task(task:Task):
	match task.type:
		Task.Type.GO_TO:
			view.go_to(task.target)
			#print("Going")
		Task.Type.GET_FROM:
		
			model.inventory.get_from(task.target,task.resource,task.amount)
			#print("Getting",task.amount)
			current_task=null
		Task.Type.DEPOSIT_TO:
	
			model.inventory.transfer_to(task.target,task.resource,task.amount)
			#print("Depositing",task.amount)
			current_task=null
	change.emit(id)		
	


func tick():
	if current_task != null:
		return

	# Repeat the saved work loop when the queue runs out
	if task_queue.is_empty() and current_state == "work":
		need_work.emit(self)

	if task_queue.is_empty():
		if current_state == "idle" and idle_tick >= 5 and model.home_building != null \
				and view.position.distance_to(model.home_marker) > 10:
			state_change("returning_home")
			task_queue = [Task.go_to(model.home_marker)]
			print("Returning Home")
			change.emit(id)	
		else:
			if current_state != "idle":
				state_change("idle")
				view.wander()
			idle_tick += 1
			return

	current_task = task_queue.pop_front()
	do_task(current_task)
	
	
func assign_building(b_:String,type:BuildingData.Category,marker:Vector2):
	match type:
		BuildingData.Category.WORK:
			model.work_building=b_
			model.work_marker=marker
			change.emit(id)
			return true
		BuildingData.Category.HOME:
			model.home_building=b_
			model.home_marker=marker
			change.emit(id)
			return true
	return false

func get_info():
	return {"id":id,"name":model.name,"home":model.home_building,
	"work":model.work_building,"icon":model.get_kin_icon(),
	"task":current_task.get_info() if current_task!=null else "Idle"}

func get_pos():
	model.position=view.position
	return model.position

func _on_view_arrived():
	model.position=view.position
	current_task=null
