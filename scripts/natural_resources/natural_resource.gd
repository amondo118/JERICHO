class_name NaturalResource
extends Entity

var data :NaturalResourceData
var category : NaturalResourceData.Category
var display_name : String
var resource : ResourceType
var marker : Vector2

signal depleted(node: NaturalResource)

func _init(data_: NaturalResourceData,position_:Vector2):
	super(position_,Inventory.d2i(data_.starting_inventory,0),"n")
	data = data_
	category = data.category
	resource = data.resource
	display_name = data.display_name
	marker = position+data.marker_offset
	inventory.depleted.connect(_on_inventory_depleded)
	
	
func _on_inventory_depleded(): 
	depleted.emit(self)

func get_marker() -> Vector2:
	return marker
