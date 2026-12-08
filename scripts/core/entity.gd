class_name Entity

var id : StringName
var position : Vector2
var inventory : Inventory

static var id_counter : int = 0


signal inventory_changed(res:ResourceType,amount:int)


func _init(position_:Vector2, starting_inventory:Inventory, prefix:StringName):
	inventory=starting_inventory
	position = position_
	id = generate_id(prefix)

static func id_prefix(id_:StringName)->String:
	return id_.substr(0, 1)

static func id_number(id_: String) -> int:
	return id_.substr(1).to_int()

static func generate_id(prefix:StringName)->StringName:
	var id = prefix + str(id_counter)
	id_counter += 1
	return id

func on_component_change(id:String):
	match id:
		"inventory":
			inventory_changed.emit()
