class_name KinController




var view : CharacterBody2D
var model : Kin
var current_state: String = "idle"
var states:Array[String]=["idle","work","returning_home"]
var work_template: Array[Task] = []
var idle_tick = 0

signal need_work(k:StingName)
signal change(kin_id:String)


func get_name():
	return model.name

func _init(data_:KinData,p:=Vector2(0.0,0.0)) -> void:
	model = Kin.new(data_,p)
	view = data_.scene.instantiate()
	view.position = p
	view.id = model.id
	
	model.position = p
	state_change("idle")
	
func init():
	model.walk_component = Walk.new(model.id,view,model.kin_data.speed)
	model.walk_component.arrived.connect(_on_arrived)
	view.set_walk(model.walk_component)
	
func state_change(state_to: String): 
	match state_to:
		"idle":
			pass
			
		"work":
			pass
		"returning_home":
			pass

	current_state = state_to
	#(current_state)

func work_queue(queue:Array[Task]):
	work_template = queue.duplicate()
	model.task_runner.task_queue=queue.duplicate()
	state_change("work")




func tick():
	if current_task != null:
		return

	# Repeat the saved work loop when the queue runs out
	if model.task_queue.is_empty() and current_state == "work":
		need_work.emit(self)

	if model.task_queue.is_empty():
		if current_state == "idle" and idle_tick >= 5 and model.home_building != null \
				and view.position.distance_to(model.home_marker) > 10:
			state_change("returning_home")
			task_queue = [Task.go_to(model.home_marker)]
			#("Returning Home")
			change.emit(model.id)	
		else:
			if current_state != "idle":
				state_change("idle")
				model.walk_component.wander()
			idle_tick += 1
			return

	current_task = task_queue.pop_front()
	do_task(current_task)
	
	
func assign_building(b_:String,type:BuildingData.Category,marker:Vector2):
	match type:
		BuildingData.Category.WORK:
			model.work_building=b_
			model.work_marker=marker
			change.emit(model.id)
			return true
		BuildingData.Category.HOME:
			model.home_building=b_
			model.home_marker=marker
			change.emit(model.id)
			return true
	return false

func get_info():
	return {"id":model.id,"name":model.name,"home":model.home_building,
	"work":model.work_building,"icon":model.get_kin_icon(),
	"task":current_task.get_info() if model.task_runner.current_task!=null else "Idle"}

func get_pos():
	model.position=view.position
	return model.position

func get_id():
	return model.id

func _on_arrived(pos:Vector2):
	model.position=pos
