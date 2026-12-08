extends RefCounted
class_name Component

var id : StringName
var entity: Entity
signal change(id:String)

func _init(entity_:Entity) -> void:
	entity=entity_
	id = entity.id + "_" + StringName(self.get_class())
	change.connect(entity.on_component_change)

func on_added()-> void:
	pass


func on_removed()-> void:
	pass
