#瞬移
class_name TeleportStrategy
extends EnemyMovementStrategy

@export var teleport_interval: float = 1.8
@export var teleport_distance: float = 120.0

var _last_teleport_time: float = 0.0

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
	if time_alive - _last_teleport_time > teleport_interval:
		_last_teleport_time = time_alive
		# 注意：瞬移策略会返回零速度，Enemy 需要额外处理位置瞬移
		return Vector2.ZERO
	
	return escape_dir.normalized() * 0.3  # 瞬移后短暂慢速移动
