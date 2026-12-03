extends HBoxContainer
const BUILDING_CARD = preload("uid://cpvc8jeuux71y")

var building_cards : Dictionary = {}

signal build_building(name_id:String)

func load_cards(building_ress: Dictionary):
	for i in building_ress.keys():
		var c = BUILDING_CARD.instantiate()
		c.init(load(building_ress[i]))
		c.build_button_down.connect(func(n): build_building.emit(n))
		building_cards[i]=c
		add_child(c)
		print("loaded")
