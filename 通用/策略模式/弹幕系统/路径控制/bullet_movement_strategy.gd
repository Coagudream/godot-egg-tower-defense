class_name BulletMovementStrategy
extends RefCounted

## 生成时调用一次（可与 InitialVelocityStrategy 合并使用）（作废无用）
func get_initial_direction(spawn_pos: Vector2, center: Vector2, target_pos: Vector2) -> Vector2:
	return Vector2.RIGHT

## 每帧调用，返回下一帧期望的单位方向向量
## @current_pos   当前世界坐标
## @current_vel   当前速度向量（用于平滑转向）
## @time_alive    子弹已存活时间（秒）
## @delta         帧时间
## @target_pos    可选的目标位置（追踪用）
func get_desired_direction(_current_pos: Vector2,current_vel: Vector2,_time_alive: float,_delta: float,_target_pos: Vector2 = Vector2.INF) -> Vector2:
	# 默认保持直线
	return current_vel.normalized() if current_vel.length_squared() > 0 else Vector2.RIGHT
