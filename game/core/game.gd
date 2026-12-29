extends Node


@export var bootstrap : Resource


@onready var kin_manager: Node = $KinManager
@onready var building_manager: Node = $BuildingManager
@onready var resource_manager: Node = $NaturalResourceManager
@onready var hud: Control =$"../Ui/Hud"


signal on_tick



func _ready() -> void:
	load_bootstrap(bootstrap)
	
	
func load_bootstrap(b:Resource):
	kin_manager.load_bootstrap(b)
	resource_manager.initialize_resources()
	


func _on_tick_timeout() -> void:
	on_tick.emit()
