class_name OrbitMovementStrategy
extends BulletMovementStrategy

var orbit_center: Vector2
var angular_speed: float = 180.0   # 度/秒
var radius: float

func _init(center: Vector2, r: float = 100.0, speed: float = 180.0) -> void:
	orbit_center = center
	radius = r
	angular_speed = speed

func get_desired_direction(
	current_pos: Vector2,
	_vel: Vector2,
	time_alive: float,
	_delta: float,
	_t: Vector2 = Vector2.INF
) -> Vector2:
	# 修复：先计算总角度（度），再转换为弧度
	var angle_deg :float = angular_speed * time_alive
	var angle_rad :float = deg_to_rad(angle_deg)
	var target_point:Vector2 = orbit_center + Vector2(radius, 0).rotated(angle_rad)
	return (target_point - current_pos).normalized()
