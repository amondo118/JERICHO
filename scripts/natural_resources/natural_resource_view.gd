extends Node2D
class_name NaturalResourceView


const TREE = preload("uid://cxt5gglap60b6")
var data:NaturalResourceData

func _ready() -> void:
	data=TREE
	
func get_category():
	return data.category
