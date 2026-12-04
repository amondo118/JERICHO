class_name BuildingCatalog extends Resource

@export var buildings: Array[BuildingData] = []

func get_by_id(id: StringName) -> BuildingData:
    for building in buildings:
        if building.id == id:
            return building
    return null