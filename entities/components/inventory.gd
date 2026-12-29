class_name Inventory
extends Component

var resources :Dictionary[ResourceType,int] = {}
var current_storage := 0
var max_storage := 0
signal depleted(res:ResourceType)
signal changed(res:ResourceType, amount:int)



func _init(entity:StringName,_initial:Dictionary={},_storageMax:int=0):
	super(entity)
	id="inventory"
	current_storage=0
	max_storage=_storageMax
	if _initial.size()>0:
		for res in _initial.keys():
			add(res,_initial[res])


func add(type :ResourceType, quantity:int) -> bool:
	if quantity<=0 or not can_add(quantity):
		return false
	if resources.has(type):
		resources[type]+=quantity
	else:
		resources[type]=quantity
	current_storage+=quantity
	changed.emit(type,quantity)
	return true

func remove(type :ResourceType, quantity:int) -> bool:
	if quantity<=0 or not has(type,quantity):
		return false
	resources[type]-=quantity
	current_storage-=quantity
	changed.emit(type,-quantity)
	if resources[type]==0:
		resources.erase(type)
		if current_storage==0:
			depleted.emit(type)
	return true
	
func amount(type :ResourceType) -> int:
		return resources.get(type,0)
	

func has(type : ResourceType,quantity: int = 1)->bool:
	return resources.has(type) and resources[type]>=quantity
	
func can_add(quantity:int) -> bool:
	return current_storage + quantity <= max_storage
	
func transfer_to(other:Inventory,type :ResourceType, quantity:int)->bool:
	if  has(type,quantity) and other.can_add(quantity):
		remove(type,quantity)
		other.add(type,quantity)

		return true
	prints(has(type,quantity) , other.can_add(quantity),quantity,current_storage)
	return false
	
func get_from(other:Inventory,type :ResourceType, quantity:int)->bool:
	if  other.has(type,quantity) and can_add(quantity):
		other.remove(type,quantity)
		add(type,quantity)

		return true
	prints(other.has(type,quantity) , can_add(quantity))
	return false

func get_inventory_string() -> String:
	var s:String=""
	for res in resources:
		s+=res.display_name+": "+String.num_int64(resources[res])+" / "+String.num_int64(max_storage)+"\t"
	return s
