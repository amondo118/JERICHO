extends Node
class_name NaturalResourceManager

const TREE_DATA = preload("uid://cxt5gglap60b6")
@onready var world: Node2D = $"../../World"



var nodes: Dictionary[Node2D,NaturalResource]




func _ready():
	pass

		
func get_nearest_pos(pos_:Vector2):
	var nearest = null
	var nearest_dist = INF
	
	
	for p in nodes.values():
		var dist =  p.position.distance_squared_to(pos_)
		if dist < nearest_dist:
			nearest_dist = dist
			nearest = p.position
	return nearest.marker
	
func get_nearest(pos_:Vector2):
	var nearest = null
	var nearest_dist = INF
	
	
	for p in nodes.values():
		var dist =  p.position.distance_squared_to(pos_)
		if dist < nearest_dist:
			nearest_dist = dist
			nearest = p
	return nearest



	
func _on_depleted(model: NaturalResource):
	var node = nodes.find_key(model)
	if node != null:
		nodes.erase(node)
		node.queue_free()

func _on_managers_on_tick() -> void:
	pass

func initialize_resources():
	for n:Node2D in %World.get_children():
		if n is NaturalResourceView:
			var model = NaturalResource.new(n.data,n.position)
			n.model=model
			nodes[n]=model
			model.depleted.connect(_on_depleted)
