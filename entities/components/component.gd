@abstract
extends RefCounted
class_name Component

var id:StringName
var entity: StringName
signal change(id:StringName)

func _init(entity_:StringName) -> void:
	entity=entity_

func on_added()-> void:
	pass

func on_removed()-> void:
	pass
