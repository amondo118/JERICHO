extends Resource
class_name BuildingData

@export var scene : PackedScene
@export var display_name : StringName
@export var resource: ResourceType
@export var starting_inventory:Dictionary[ResourceType,int]
@export var max_storage : int
@export var marker_offset : Vector2
@export var job_title : String
@export var icon : CompressedTexture2D
