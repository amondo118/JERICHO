extends Node
class_name LaborManager

@onready var hud: HUD = $"../../Ui/Hud"
@onready var kin_manager: KinManager = $"../KinManager"
@onready var building_manager: BuildingManager = $"../BuildingManager"
@onready var resource_manager: NaturalResourceManager =$"../NaturalResourceManager"
@onready var selection_manager: SelectionManager = $"../SelectionManager"

func _on_hud_assign_kin_to(target: String) -> void:
	var b :BuildingController = building_manager.get_controller(target)
	if b == null:
		return
	var k: KinController = kin_manager.get_controller(kin_manager.get_unassigned(b.get_category()))
	if k == null:
		return
	
	if not (b.model.workplace.can_assign_kin() if b.get_category()==BuildingData.Category.WORK else b.model.home.can_assign_kin()):
		return
	if kin_manager.assign_kin(k.get_id(), target,b.get_category(),b.get_marker()):
		if building_manager.assign_kin(target, kin_manager.get_controller(k.get_id())):
			if b.get_category()==BuildingData.Category.WORK: _assign_work(kin_manager.get_controller(k.get_id()))
			print(kin_manager.get_controller(k.get_id()).get_name() + " assigned to " + b.get_name() + " as " +( "work" if b.get_category()==BuildingData.Category.WORK else "home"))



func _assign_work(kin: KinController):
	var b: BuildingController = building_manager.get_controller(kin.model.worker.get_b_id())
	if b == null:
		return
	var tree = resource_manager.get_nearest(b.get_marker())
	if tree == null:
		return
	kin.work_queue(b.model.workplace.gather(tree))
