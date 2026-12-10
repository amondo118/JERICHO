extends CharacterBody2D

@onready var agent := $NavigationAgent2D
@onready var animated_sprite_2d := $AnimatedSprite2D
var anim
enum State {idle, walk, gather}
var current_state = State.idle
var id:String
var walk:Walk

func _ready():
	set_state(State.idle)

func set_walk(w:Walk):
	walk=w

func animate():
	match current_state:
		State.idle:
			anim = "idle"
		State.walk:
			anim = "walk"
		State.gather:
			anim = "idle"
	animated_sprite_2d.animation=anim

func set_state(s:State):
	current_state = s 
	animate()

func gather():
	set_state(State.gather)


func get_id() -> String:
	return id

func _physics_process(_delta):
	if walk.state == Walk.State.walk:
		walk.walk()
