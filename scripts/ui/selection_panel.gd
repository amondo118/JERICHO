extends Control
class_name SelectionPanel


@onready var kin_selection_panel :Dictionary={
	"panel": $Kin,
	"name": $Kin/MarginContainer/VBoxContainer/PanelContainer/MarginContainer/HBoxContainer/Name1,
	"home": $Kin/MarginContainer/VBoxContainer/PanelContainer4/MarginContainer/HBoxContainer/Home1,
	"work":$Kin/MarginContainer/VBoxContainer/PanelContainer5/MarginContainer/HBoxContainer/Work1,
	"task":$Kin/MarginContainer/VBoxContainer/PanelContainer6/MarginContainer/HBoxContainer/Task1
}
@onready var building_selection_panel:Dictionary ={
	"panel": $Building,
	"name":$Building/MarginContainer/VBoxContainer/PanelContainer/MarginContainer/HBoxContainer/Type1,
	"kin_label":$Building/MarginContainer/VBoxContainer/PanelContainer4/MarginContainer/HBoxContainer/Kin,
	"kin_count":$Building/MarginContainer/VBoxContainer/PanelContainer4/MarginContainer/HBoxContainer/kin_count,
	"job":$Building/MarginContainer/VBoxContainer/PanelContainer5/MarginContainer/HBoxContainer/Job2,
	"inventory":$Building/MarginContainer/VBoxContainer/PanelContainer6/MarginContainer/HBoxContainer/Inv1
}

var selected_id=""

signal exit_selection()

func hide_selectionpanel():
	selected_id=""
	kin_selection_panel["panel"].hide()
	building_selection_panel["panel"].hide()

func _on_select_kin(kin:Dictionary,_id:String=""):
	selected_id=_id
	kin_selection_panel["name"].text = kin["name"]
	kin_selection_panel["home"].text = kin["home"]
	kin_selection_panel["work"].text = kin["work"]
	kin_selection_panel["task"].text = kin["task"]
	
func _on_select_building(building:Dictionary,_id:String=""):
	selected_id=_id
	building_selection_panel["name"].text= building["name"]
	building_selection_panel["kin_label"].text= building["kin_label"]
	building_selection_panel["kin_count"].text= String.num_int64(building["kin_count"])
	building_selection_panel["job"].text= building["job"]
	building_selection_panel["inventory"].text= building["inventory"]


func update_info(info:Dictionary):
	if info["id"].begins_with("k"):
		building_selection_panel["panel"].hide()
		kin_selection_panel["panel"].show()
		_on_select_kin(info,info["id"])
	elif info["id"].begins_with("b"):
		kin_selection_panel["panel"].hide()
		building_selection_panel["panel"].show()
		_on_select_building(info,info["id"])






func _on_button_button_down() -> void:
	hide_selectionpanel()
	exit_selection.emit()
