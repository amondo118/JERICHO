class_name NaturalResource
extends Entity

var data :NaturalResourceData
var display_name : String
var resource : ResourceType
var marker : Vector2

signal depleted(node: NaturalResource)

func _init(data_: NaturalResourceData,position_:Vector2,_id:StringName=""):
	super(data_.starting_inventory.duplicate(),data_.max_storage,position_,_id)
	data = data_
	resource = data.resource
	display_name = data.display_name
	marker = position+data.marker_offset
	inventory.depleted.connect(_on_inventory_depleded)
	
	
func _on_inventory_depleded(): 
	depleted.emit(self)
