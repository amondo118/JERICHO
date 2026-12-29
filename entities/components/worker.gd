class_name Worker extends Component

var work_marker:Vector2
var work_building : String

signal assigned
signal unassigned
signal reassigned
signal need_work


func _init(ent:StringName, b_id:StringName ="",marker=Vector2(0.0,0.0)):
	super(ent)
	assign(b_id,marker)


func assign(b_id:StringName,marker):
	if work_building=="" and b_id!="":
		assigned.emit()
	elif work_building==b_id:
		reassigned.emit()
	elif work_building!="" and b_id=="":
		unassigned.emit()
	work_building=b_id
	work_marker=marker
	
func is_assigned():
	return work_building!=""
	

func get_b_id():
	return work_building

func get_marker():
	return work_marker
	
func _on_empty_queue(state:String,last_task_failed:bool):
	if state == "work" and not last_task_failed:
		need_work.emit()
	elif state=="work":
		pass

	
