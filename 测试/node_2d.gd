extends Node2D


var L :Node

func _on_option_button_item_selected(index: int) -> void:
	match index:
		0:L.creation_position = Launcher.CREATION_POSITION.Single
		1:L.creation_position = Launcher.CREATION_POSITION.FanSpread
		2:L.creation_position = Launcher.CREATION_POSITION.Ring
		3:L.creation_position = Launcher.CREATION_POSITION.Spiral



func _on_option_button_2_item_selected(index: int) -> void:
	match index:
		0:L.creation_movement = Launcher.CREATION_MOVEMENT.Straight
		1:L.creation_movement = Launcher.CREATION_MOVEMENT.Homing
		2:L.creation_movement = Launcher.CREATION_MOVEMENT.Orbit
		3:L.creation_movement = Launcher.CREATION_MOVEMENT.SinusWave
		4:L.creation_movement = Launcher.CREATION_MOVEMENT.Spiral


func _on_spin_box_value_changed(value: float) -> void:
	L = get_tree().get_first_node_in_group("launcher") as Launcher
	if L:
		L.attribute_component.find_attribute("count").set_value(value)
