class_name DirectionSelectionManager
extends Node2D


func set_all_direction_selection() -> void:
	for child:DirectionSelection in get_children():
		child.can_change_dir = true
