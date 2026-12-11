extends Resource
class_name KinData

@export var scene : PackedScene
@export var names : Array[StringName] = ["Jon", "Adim", "Noe", "Leo","Isa","Davo"]
@export var starting_inventory: Dictionary[ResourceType,int]={}
@export var max_storage: int
@export var icon : CompressedTexture2D
@export var speed :int
