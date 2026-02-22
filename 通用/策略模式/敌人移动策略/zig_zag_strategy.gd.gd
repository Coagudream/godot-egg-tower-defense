#之
class_name ZigZagStrategy
extends EnemyMovementStrategy

@export var zigzag_angle: float = 45.0
@export var switch_interval: float = 5

func get_desired_velocity(
	current_pos: Vector2,
	_current_vel: Vector2,
	_delta: float,
	time_alive: float,
	bounds: Rect2,
	initial_dir: Vector2,
	_escape_dir: Vector2,
	_target: Vector2 = Vector2.INF
) -> Vector2:
	var phase :int = floor(time_alive / switch_interval) as int
	var sign :float = 1.0 if phase % 2 == 0 else -1.0
	var angle :float= sign * zigzag_angle
	var dir : Vector2= initial_dir.rotated(deg_to_rad(angle)).normalized()
	
	if use_bounds and not bounds.has_point(current_pos):
		dir = _bounce_velocity(dir, current_pos, bounds)
	return dir.normalized()
