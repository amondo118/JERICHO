extends Resource
class_name BuildingData

enum Components{WORKPLACE,HOME}
enum Category{WORK,HOME}
@export var type_id : StringName
@export var display_name : StringName
@export var icon : CompressedTexture2D
@export var scene : PackedScene
@export var resources: Array[ResourceType]
@export var cost : Dictionary[ResourceType,int]
@export var starting_inventory:Dictionary[ResourceType,int]={}
@export var max_storage : int
@export var max_kin :int
@export var job_title : String
@export var components : Array[Components] 
@export var category: Category
@export var marker_offset : Vector2
@export var footprint :Array[Vector2i]
