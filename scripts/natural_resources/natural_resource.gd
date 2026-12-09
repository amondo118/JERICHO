class_name NaturalResource
extends Entity

var data :NaturalResourceData
var category : NaturalResourceData.Category
var display_name : String
var resource : ResourceType
var marker : Vector2
var view: NaturalResourceView

signal depleted(model: NaturalResource)

func _init(data:NaturalResourceData,pos:Vector2):
	data=data
	super(pos,"n")
	inventory = Inventory.new(id,data.starting_inventory,data.max_storage)
	gatherable = Gatherable.new(id,inventory)
	gatherable.depleted.connect(func(entity:StringName):
		depleted.emit(self)
	)
	category = data.category
	resource = data.resource
	display_name = data.display_name
	marker = position+data.marker_offset
	

	
	

		

func get_marker() -> Vector2:
	return marker
