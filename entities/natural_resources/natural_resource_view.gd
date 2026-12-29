extends Node2D
class_name NaturalResourceView


var data:NaturalResourceData

func _ready() -> void:
	data=load("res://entities/natural_resources/tree.tres")
	
func get_category():
	return data.category
