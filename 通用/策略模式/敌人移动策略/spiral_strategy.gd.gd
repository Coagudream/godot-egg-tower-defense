#螺旋
class_name SpiralStrategy
extends EnemyMovementStrategy

@export var spiral_speed: float = 300.0   # 度/秒
@export var radius_growth: float = 60.0   # 每秒半径增加

func get_desired_velocity(
	current_pos: Vector2,
	current_vel: Vector2,
	delta: float,
	time_alive: float,
	bounds: Rect2,
	initial_dir: Vector2,
	escape_dir: Vector2,
	_target: Vector2 = Vector2.INF
) -> Vector2:
	var angle :float= deg_to_rad(spiral_speed * time_alive)
	var radius :float = 40.0 + time_alive * radius_growth
	var offset :Vector2= Vector2(radius, 0).rotated(angle)
	var dir :Vector2= (escape_dir * 0.6 + offset.normalized() * 0.4).normalized()
	
	if use_bounds and not bounds.has_point(current_pos):
		dir = _bounce_velocity(dir, current_pos, bounds)
	return dir.normalized()
