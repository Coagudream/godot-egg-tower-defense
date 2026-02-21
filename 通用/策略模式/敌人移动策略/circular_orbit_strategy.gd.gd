#回转
class_name CircularOrbitStrategy
extends EnemyMovementStrategy

var orbit_center_offset: Vector2 = Vector2(0, -100)  # 相对于出生点的圆心偏移
var angular_speed: float = 120.0   # 度/秒

var _orbit_center: Vector2 = Vector2.ZERO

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
	if _orbit_center == Vector2.ZERO:
		_orbit_center = current_pos + orbit_center_offset
	
	var angle :float = deg_to_rad(angular_speed * time_alive)
	var target_point :Vector2 = _orbit_center + Vector2(80, 0).rotated(angle)
	var dir :Vector2 = (target_point - current_pos).normalized()
	
	if use_bounds and not bounds.has_point(current_pos):
		dir = _bounce_velocity(dir, current_pos, bounds)
	return dir.normalized()
