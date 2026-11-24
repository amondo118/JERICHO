extends Resource
class_name KinData

@export var scene : PackedScene
@export var names : Array[StringName] = ["Jon", "Adim", "Noe", "Leo","Isa","Davo"]
@export var inv: Dictionary[ResourceType,int]
@export var max_storage: int
@export var icon : CompressedTexture2D