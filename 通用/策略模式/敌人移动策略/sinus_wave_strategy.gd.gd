#波浪
class_name SinusWaveStrategy
extends EnemyMovementStrategy

@export var amplitude: float = 80.0
@export var frequency: float = 4.0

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
	
	var base_dir :Vector2 = initial_dir.lerp(escape_dir, clamp(time_alive / 4.0, 0.0, 1.0)).normalized()
	var perp :Vector2 = base_dir.rotated(deg_to_rad(90))
	var wave :float = sin(time_alive * frequency) * amplitude
	var vel :Vector2 = (base_dir + perp * wave).normalized()
	
	if use_bounds and not bounds.has_point(current_pos):
		vel = _bounce_velocity(vel, current_pos, bounds)
	return vel.normalized()
