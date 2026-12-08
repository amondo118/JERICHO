extends RefCounted
class_name Component

var entity: StringName
signal change(args:Array)

func _init(entity_:Entity) -> void:
	entity=entity_.get_id()


func on_added()-> void:
	pass


func on_removed()-> void:
	pass
