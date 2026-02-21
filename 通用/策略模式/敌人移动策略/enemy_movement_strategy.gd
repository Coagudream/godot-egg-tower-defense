#基类
class_name EnemyMovementStrategy
extends RefCounted

## 是否启用边界限制
var use_bounds: bool = false

## 策略每帧返回给 Enemy 的期望速度向量
func get_desired_velocity(
	current_pos: Vector2,
	current_vel: Vector2,
	delta: float,
	time_alive: float,
	bounds: Rect2,
	initial_dir: Vector2,
	escape_dir: Vector2,
	target_pos: Vector2 = Vector2.INF   # 用于追踪等策略
) -> Vector2:
	push_error("EnemyMovementStrategy 是抽象基类，请使用具体子类")
	return Vector2.ZERO


## 辅助函数：把位置限制在 Rect2 内（用于边界策略）
func _clamp_to_bounds(pos: Vector2, bounds: Rect2) -> Vector2:
	return pos.clamp(bounds.position, bounds.end)


## 辅助函数：边界反弹（改变方向）
func _bounce_velocity(vel: Vector2, pos: Vector2, bounds: Rect2) -> Vector2:
	var new_vel :Vector2= vel
	if pos.x <= bounds.position.x or pos.x >= bounds.end.x:
		new_vel.x = -new_vel.x
	if pos.y <= bounds.position.y or pos.y >= bounds.end.y:
		new_vel.y = -new_vel.y
	return new_vel
