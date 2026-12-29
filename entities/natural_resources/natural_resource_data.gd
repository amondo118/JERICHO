extends Resource
class_name NaturalResourceData

enum Category { TREE, ROCK, ORE } #temp
@export var category :Category
@export var display_name: String
@export var scene : PackedScene
@export var resource : ResourceType
@export var starting_inventory : Dictionary[ResourceType,int]
@export var max_storage : int
@export var marker_offset: Vector2
