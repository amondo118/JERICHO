class_name Resident extends Component

var home_marker:Vector2
var home_building : String

signal assigned
signal unassigned
signal reassigned

func _init(ent:StringName, b_id:StringName ="",marker=Vector2(0.0,0.0)):
	super(ent)
	assign(b_id,marker)


func assign(b_id:StringName,marker):
	if home_building=="" and b_id!="":
		assigned.emit()
	elif home_building==b_id:
		reassigned.emit()
	elif home_building!="" and b_id=="":
		unassigned.emit()
	home_building=b_id
	home_marker=marker
	
func is_assigned():
	return home_building!=""

func get_b_id():
	return home_building

func get_marker():
	return home_marker
