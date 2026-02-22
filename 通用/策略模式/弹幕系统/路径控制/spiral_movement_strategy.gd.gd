#螺旋路径
class_name SpiralMovementStrategy
extends BulletMovementStrategy

@export var spiral_speed: float = 360.0      # 每秒旋转角度
@export var radius_growth: float = 30.0      # 每秒半径增加（可为负）

var initial_angle: float = 0.0
var initial_radius: float = 0.0

func _init(start_angle: float = 0.0, start_radius: float = 50.0) -> void:
	initial_angle = start_angle
	initial_radius = start_radius

func get_desired_direction(
	_current_pos: Vector2,
	_current_vel: Vector2,
	time_alive: float,
	_delta: float,
	_target: Vector2 = Vector2.INF
) -> Vector2:
	var angle :float= initial_angle + time_alive * deg_to_rad(spiral_speed)
	var radius :float = initial_radius + time_alive * radius_growth
	var offset :Vector2 = Vector2(radius, 0).rotated(angle)
	return offset.normalized()  # 径向向外（或改成切向）
