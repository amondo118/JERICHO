class_name TaskRunner
extends Component

signal task_finished(task:Task)
signal task_failed(task:Task)
signal queue_empty


var task_queue:Array[Task]=[]
var current_task = null
var inventory :Inventory
var walk:Walk



func _init(entity_:StringName,inv:Inventory,walk_:Walk):
	super(entity_)
	id="task_runner"
	inventory = inv
	walk = walk_
	walk.arrived.connect(_on_arrived)
	walk.failed.connect(_on_walk_failed)

func set_queue(q:Array[Task]):
	task_queue=q.duplicate()

func do_task(task:Task):
	var t:bool = true
	match task.type:
		Task.Type.GO_TO:
			walk.go_to(task.target)
			#("Going")
		Task.Type.GET_FROM:
		
			t=inventory.get_from(task.target,task.resource,task.amount)
			#("Getting",task.amount)
			current_task=null
		Task.Type.DEPOSIT_TO:
	
			t=inventory.transfer_to(task.target,task.resource,task.amount)
			#print("Depositing",task.amount)
			current_task=null
		_:
			pass
	change.emit(entity)
	return t
	
func _on_arrived(pos:Vector2):
	current_task=null

func _on_walk_failed():
	print("failed walk")


func tick():
	if current_task != null:
		return
	if task_queue.is_empty():
		queue_empty.emit()
		return

	current_task = task_queue.pop_front()
	if not do_task(current_task):
		task_failed.emit(current_task)
		print("failed")
