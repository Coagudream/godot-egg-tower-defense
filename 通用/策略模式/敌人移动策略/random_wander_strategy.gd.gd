#随机游走
class_name RandomWanderStrategy
extends EnemyMovementStrategy

@export var change_direction_interval: float = 1.2
var _current_dir: Vector2 = Vector2.RIGHT
var _last_change: float = 0.0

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
	if time_alive - _last_change > change_direction_interval:
		_last_change = time_alive
		_current_dir = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	
	var vel :Vector2= _current_dir
	if use_bounds and not bounds.has_point(current_pos):
		vel = _bounce_velocity(vel, current_pos, bounds)
		_current_dir = vel
	return vel.normalized()
