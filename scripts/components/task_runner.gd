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
	match task.type:
		Task.Type.GO_TO:
			model.walk_component.go_to(task.target)
			#("Going")
		Task.Type.GET_FROM:
		
			model.inventory.get_from(task.target,task.resource,task.amount)
			#("Getting",task.amount)
			current_task=null
		Task.Type.DEPOSIT_TO:
	
			model.inventory.transfer_to(task.target,task.resource,task.amount)
			#print("Depositing",task.amount)
			current_task=null
	change.emit(model.id)		
	
func _on_arrived():
    current_task=null

func _on_walk_failed():
    pass