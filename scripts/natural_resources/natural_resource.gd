class_name NaturalResource
extends Entity

var data :NaturalResourceData
var category : NaturalResourceData.Category
var display_name : String
var resource : ResourceType
var marker : Vector2
var view: NaturalResourceView

signal depleted(node: NaturalResource)

func _init(view_:NaturalResourceView):
	view=view_
	data=view.data
	super(view.position,"n")
	inventory = Inventory.new(id,data.starting_inventory,data.max_storage)
	category = data.category
	resource = data.resource
	display_name = data.display_name
	marker = position+data.marker_offset
	inventory.depleted.connect(_on_inventory_depleded)

	
	
func _on_inventory_depleded(res:ResourceType): 
	depleted.emit(self)

func get_marker() -> Vector2:
	return marker
