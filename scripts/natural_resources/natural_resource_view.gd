extends Node2D
class_name NaturalResourceView
@onready var marker_2d: Marker2D = %Marker2D

const TREE = preload("uid://cxt5gglap60b6")
var data:NaturalResourceData

func _ready() -> void:
	data=TREE
	data.marker_offset = marker_2d.position

func get_category():
	return data.category
