class_name GashaponPos
extends Node2D

@onready var icon: TextureRect = %Icon

@export var gashapon_res:GashaponRes:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_res = v
		icon.texture = gashapon_res.icon

func _on_area_2d_area_entered(area: Area2D) -> void:
	print("ASJKBDKJASDNJK")


func _on_area_2d_area_exited(area: Area2D) -> void:
	print("ASDASDZXCZXCxzcASdA")
