#追踪
class_name HomingStrategy
extends EnemyMovementStrategy

@export var turn_speed: float = 160.0   # 度/秒

func get_desired_velocity(
	current_pos: Vector2,
	current_vel: Vector2,
	delta: float,
	time_alive: float,
	bounds: Rect2,
	initial_dir: Vector2,
	escape_dir: Vector2,
	target_pos: Vector2 = Vector2.INF
) -> Vector2:
	if not target_pos.is_finite():
		return escape_dir.normalized()
	
	var desired :Vector2 = (target_pos - current_pos).normalized()
	var max_turn : float = deg_to_rad(turn_speed * delta)
	var angle_diff : float = current_vel.angle_to(desired) if current_vel.length_squared() > 0 else 0.0
	var turn : float= clamp(angle_diff, -max_turn, max_turn)
	var dir :Vector2 = current_vel.rotated(turn).normalized() if current_vel.length_squared() > 0 else desired
	
	if use_bounds and not bounds.has_point(current_pos):
		dir = _bounce_velocity(dir, current_pos, bounds)
	return dir.normalized()
