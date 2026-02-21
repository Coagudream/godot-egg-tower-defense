@tool
class_name SmoothPath
extends Path2D

@export var spline_length : float = 100
@export var width :float = 1.1
@export var color :Color = Color(1.0,1.0,1.0,1.0)
@export var smooth : bool = false:
	set(v):
		smooth = v
		if smooth:
			var point_count :int = curve.get_point_count()
			for i in point_count:
				var spline :Vector2 = _get_spline(i)
				curve.set_point_in(i, -spline)
				curve.set_point_out(i, spline)
				
		if not smooth:
			for i in curve.get_point_count():
				curve.set_point_in(i, Vector2())
				curve.set_point_out(i, Vector2())

func _get_spline(i:int) -> Vector2:
	var last_point :Vector2 = _get_point(i - 1)
	var next_point :Vector2 = _get_point(i + 1)
	var spline :Vector2 = last_point.direction_to(next_point) * spline_length
	return spline

func _get_point(i:int) -> Vector2 :
	var point_count :int = curve.get_point_count()
	i = wrapi(i, 0, point_count - 1)
	return curve.get_point_position(i)


func _draw() -> void:
	var points: PackedVector2Array = curve.get_baked_points()
	if points:
		draw_polyline(points, color, width, true)
