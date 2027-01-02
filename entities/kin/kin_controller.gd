class_name KinController

var view : CharacterBody2D
var model : Kin
var current_state: String = "idle"
var states:Array[String]=["idle","work","returning_home"]
var work_template: Array[Task] = []
var idle_tick = 0
var last_task_failed:=false

signal need_work(k:StringName)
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
	model.resident=Resident.new(model.id)
	model.worker=Worker.new(model.id)
	model.walk_component = Walk.new(model.id,view,model.kin_data.speed)
	model.walk_component.arrived.connect(_on_arrived)
	model.task_runner = TaskRunner.new(model.id,model.inventory,model.walk_component)
	model.task_runner.queue_empty.connect(func():
		_on_empty_queue
		model.worker._on_empty_queue(current_state,last_task_failed)
	)
	model.task_runner.task_failed.connect(_on_task_failed)
	model.task_runner.task_finished.connect(_on_task_finished)
	model.worker.need_work.connect(func():need_work.emit(self))
	view.set_walk(model.walk_component)
	
func state_change(state_to: String): 
	

	current_state = state_to
	#(current_state)

func work_queue(queue:Array[Task]):
	work_template = queue.duplicate()
	model.task_runner.task_queue=queue.duplicate()
	state_change("work")

func set_queue(queue:Array[Task]):
	model.task_runner.set_queue(queue)


func tick():
	model.task_runner.tick()
	
	
	
func assign_building(b_:String,type:BuildingData.Category,marker:Vector2):
	match type:
		BuildingData.Category.WORK:
			model.worker.assign(b_,marker)
			change.emit(model.id)
			return true
		BuildingData.Category.HOME:
			model.resident.assign(b_,marker)
			change.emit(model.id)
			return true
	return false

func get_info():
	return {"id":model.id,"name":model.name,"home":model.resident.get_b_id(),
	"work":model.worker.get_b_id(),"icon":model.get_kin_icon(),
	"task":model.task_runner.current_task.get_info() if model.task_runner.current_task!=null else "Idle"}

func get_pos():
	model.position=view.position
	return model.position

func get_id():
	return model.id

func _on_arrived(pos:Vector2):
	model.position=pos

func _on_task_finished(t:Task):
	print("task done")
	last_task_failed=false

func _on_task_failed(t:Task):
	print("task failed")
	last_task_failed=true

func _on_empty_queue():
	
	if current_state == "idle" and idle_tick >= 40 and model.resident.is_assigned():
		state_change("returning_home")
		set_queue([Task.go_to(model.resident.get_marker())])
		print("returning")
		change.emit(model.id)	
	else:
		if current_state != "idle":
			state_change("idle")
			model.walk_component.wander()
		idle_tick += 1
		return
