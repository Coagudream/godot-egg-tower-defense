#反弹
class_name BoundaryBounceStrategy
extends EnemyMovementStrategy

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
	var vel := current_vel if current_vel.length_squared() > 0 else initial_dir.normalized()
	if use_bounds and not bounds.has_point(current_pos):
		vel = _bounce_velocity(vel, current_pos, bounds)
	return vel.normalized()
