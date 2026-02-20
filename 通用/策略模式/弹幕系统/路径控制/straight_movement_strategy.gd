#直线
class_name StraightMovementStrategy
extends BulletMovementStrategy

func get_desired_direction(_current_pos: Vector2,_current_vel: Vector2,_time_alive: float,_delta: float,_target_pos: Vector2 = Vector2.INF) -> Vector2:
	return _current_vel.normalized()
