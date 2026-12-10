extends Node
class_name NaturalResourceManager


@onready var world: Node2D = $"../../World"



var nodes: Dictionary[Node2D,NaturalResource]



func initialize_resources():
	for n:Node2D in %World.get_children():
		if n is NaturalResourceView:
			var model = NaturalResource.new(n.data,n.position)
			nodes[n]=model
			model.depleted.connect(_on_depleted)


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
	return nearest
	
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
	for n in nodes.keys():
		if nodes[n]==model:
			nodes.erase(n)
			n.queue_free()
			#print("Depleted3")
			break

func _on_managers_on_tick() -> void:
	pass
