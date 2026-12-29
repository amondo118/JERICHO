extends HBoxContainer
const BUILDING_CARD = preload("uid://cpvc8jeuux71y")

const BUILDING_CATALOG = preload("uid://dwssip0h8dbxf")


var building_cards : Dictionary = {}

signal build_building(building_data: BuildingData)

func _ready() -> void:
	for i in BUILDING_CATALOG.buildings:
		var c = BUILDING_CARD.instantiate()
		c.init(i)
		c.build_button_down.connect(func(n): build_building.emit(n))
		building_cards[i]=c
		add_child(c)
		print("loaded")
