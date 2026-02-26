#波浪
class_name SinusWaveMovementStrategy
extends BulletMovementStrategy

@export var amplitude: float = 1200.0
@export var frequency: float = 1000.0
var base_direction: Vector2

func _init(base_dir: Vector2 = Vector2.RIGHT) -> void:
	base_direction = base_dir.normalized()

func get_desired_direction(
	_pos: Vector2,
	current_vel: Vector2,
	time_alive: float,
	delta: float,
	_target: Vector2 = Vector2.INF
) -> Vector2:
	var perp : Vector2 = base_direction.rotated(deg_to_rad(90))
	var wave : float = sin(time_alive * frequency) * amplitude * delta
	return (current_vel + perp * wave).normalized()
