#追踪路径
class_name HomingMovementStrategy
extends BulletMovementStrategy

var turn_speed_deg: float = 100.0   # 每秒最大转向角度

func get_desired_direction(
	current_pos: Vector2,
	current_vel: Vector2,
	_time: float,
	delta: float,
	target_pos: Vector2 = Vector2.INF
) -> Vector2:
	if not target_pos.is_finite():
		return current_vel.normalized()
	
	var desired: Vector2 = (target_pos - current_pos).normalized()
	var max_turn :float= deg_to_rad(turn_speed_deg * delta)
	var angle_diff  :float= current_vel.angle_to(desired)
	var turn :float= clamp(angle_diff, -max_turn, max_turn)
	return current_vel.rotated(turn).normalized()
