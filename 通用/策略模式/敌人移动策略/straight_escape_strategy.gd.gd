#直线
class_name StraightEscapeStrategy
extends EnemyMovementStrategy

var transition_time: float = 10   # 从 initial 转向 escape 需要多少秒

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
	var t :float = clamp(time_alive / transition_time, 0.0, 1.0)
	var dir :Vector2 = initial_dir.lerp(escape_dir, t).normalized()
	
	if use_bounds and not bounds.has_point(current_pos):
		dir = _bounce_velocity(dir, current_pos, bounds)
	return dir.normalized()
