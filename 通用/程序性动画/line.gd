@tool
extends Node2D

@onready var line_2d: Line2D = $Line2D
@onready var line_2d_line: Line2D = $Line2DLine

@export var point_manager: PointManager
@export var interpolation:bool = false
@export var interpolation_step:int = 1

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if not interpolation:
		var points_array: PackedVector2Array
		for points:Node2D in point_manager.get_children():
			points_array.append(points.global_position)
		line_2d.points = points_array
		line_2d_line.points = points_array
		points_array.clear()
	
	else:
		var points_array: PackedVector2Array
		for points:Node2D in point_manager.get_children():
			points_array.append(points.global_position)
		var interpolated_array:PackedVector2Array = interpolate_points(points_array,interpolation_step)
		line_2d.points = interpolated_array
		line_2d_line.points = points_array
		points_array.clear()


func interpolate_points(points: PackedVector2Array, steps: int) -> PackedVector2Array:
	var result :PackedVector2Array = PackedVector2Array()
	if points.size() < 2:
		return points
	
	for i in range(points.size() - 1):
		var a : = points[i]
		var b : = points[i + 1]
		
		# 在 a 和 b 之间插值
		for s in range(steps):
			var t : = float(s) / float(steps)
			var p : = a.lerp(b, t)  # Vector2 自带 lerp 方法
			result.append(p)
	# 记得加上最后一个点
	result.append(points[points.size() - 1])
	
	return result
