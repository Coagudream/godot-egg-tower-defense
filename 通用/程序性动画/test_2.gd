@tool
extends Node2D

@onready var point: Sprite2D = $Point

@export var all_constrained_radius:float = 20:
	set(v):
		all_constrained_radius = v
		for points in get_children():
			points.constrained_radius = all_constrained_radius

@export_range(0,180,0.1) var all_min_angle_threshold:float = 100:
	set(v):
		all_min_angle_threshold = v
		for points in get_children():
			points.min_angle_threshold = all_min_angle_threshold

#
#func _input(event: InputEvent) -> void:
	#if event is InputEventMouseMotion:
		#point.global_position = get_global_mouse_position()
