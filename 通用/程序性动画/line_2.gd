@tool
extends Node2D

@export var point_manager: PointManager
@export var line_wight: float = 10

func _process(_delta: float) -> void:
	
	queue_redraw()


func _draw() -> void:
	var points_array: PackedVector2Array
	for points:Node2D in point_manager.get_children():
		points_array.append(points.global_position)
	
	#draw_polyline(points_array,Color.WHITE,line_wight)
	
	for points_position in points_array:
		draw_circle(points_position,line_wight/1.5,Color.ORANGE)
	points_array.clear()
	
	
