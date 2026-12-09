extends Component
class_name Gatherable

var inventory : Inventory
var resource : ResourceType

signal depleted(entity: StringName)

func  _init(entity_:StringName, inventory_:Inventory) -> void:
	super(entity_)
	id="gatherable"
	inventory=inventory_
	resource=inventory_.resources.keys()[0] if inventory_.resources.size()>0 else null
	inventory.depleted.connect(_on_inventory_depleded)


func _on_inventory_depleded(res:ResourceType): 
	if res==resource:
		depleted.emit(entity)
	
