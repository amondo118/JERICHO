class_name Walk
extends Component

enum State {idle, walk, gather}

var target : Vector2
var speed : float = 100.0
var view: CharacterBody2D
var agent:NavigationAgent2D

var state : State = State.idle
var wander_radius : float = 150.0
var position : Vector2

signal arrived(pos:Vector2)
signal failed(pos:Vector2)

func _init(entity_:StringName,view_:Node2D,speed_:float) -> void:
	super(entity_)
	id="mover"
	view = view_
	speed = speed_
	agent = view.get_node("NavigationAgent2D")
	set_state(State.idle)


func go_to(target_:Vector2):
	target = target_
	agent.target_position = target
	set_state(State.walk)


func set_state(s:State):
	state = s
	view.set_state(s)

func update_position():
	position=view.position

func wander():
	var random_offset = Vector2(randf_range(-wander_radius, wander_radius), randf_range(-wander_radius, wander_radius))
	var random_target = view.global_position + random_offset
	go_to(random_target)

func walk():
	if agent.is_navigation_finished():
		update_position()
		set_state(State.idle)
		arrived.emit(position)
		
	else:
		var next_position = agent.get_next_path_position()
		var direction = (next_position - view.global_position).normalized()
		view.velocity = direction * speed
		view.move_and_slide()
