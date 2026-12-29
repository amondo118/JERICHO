extends Control
class_name SelectionPanel


@onready var kin_selection_panel :Dictionary={
	"panel": $Kin,
	"name": $Kin/VBoxContainer/PanelContainer/MarginContainer/HBoxContainer/Name1,
	"home": $Kin/VBoxContainer/PanelContainer4/MarginContainer/HBoxContainer/Home1,
	"work":$Kin/VBoxContainer/PanelContainer5/MarginContainer/HBoxContainer/Work1,
	"task":$Kin/VBoxContainer/PanelContainer6/MarginContainer/HBoxContainer/Task1
}
@onready var building_selection_panel:Dictionary ={
	"panel": $Building,
	"name":$Building/VBoxContainer/PanelContainer/MarginContainer/HBoxContainer/Type1,
	"kin_label":$Building/VBoxContainer/PanelContainer4/MarginContainer/HBoxContainer/Kin,
	"kin_count":$Building/VBoxContainer/PanelContainer4/MarginContainer/HBoxContainer/kin_count,
	"job":$Building/VBoxContainer/PanelContainer5/MarginContainer/HBoxContainer/Job2,
	"inventory":$Building/VBoxContainer/PanelContainer6/MarginContainer/HBoxContainer/Inv1
}

var selected_id=""
signal deselected


func hide_selectionpanel():
	selected_id=""
	kin_selection_panel["panel"].hide()
	building_selection_panel["panel"].hide()

func _on_select(info:Dictionary):
	selected_id=info["id"]
	match Entity.id_prefix(selected_id):
		"k":
			building_selection_panel["panel"].hide()
			kin_selection_panel["panel"].show()
			
			for i in info.keys():
				if kin_selection_panel.has(i):
					kin_selection_panel[i].text=info[i]
		"b":
			kin_selection_panel["panel"].hide()
			building_selection_panel["panel"].show()
			for i in info.keys():
				if building_selection_panel.has(i):
					building_selection_panel[i].text=info[i]


func _on_button_button_down() -> void:
	hide_selectionpanel()
	deselected.emit()


func _on_selected() -> void:
	pass # Replace with function body.
