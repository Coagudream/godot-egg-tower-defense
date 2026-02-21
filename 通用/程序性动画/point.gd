@tool
extends Marker2D

@onready var anchor: Marker2D = $"../../Anchor"

@export var up_point:Node2D
@export var down_point:Node2D
@export var constrained_radius:float = 15
@export_range(0,180,0.1) var min_angle_threshold:float = 100

func _process(_delta: float) -> void:
	constrained()

func constrained() -> void:
	if down_point:
		if up_point:
			#中间的点
			var down_point_position :Vector2 =enforce_min_angle_signed(up_point.global_position,self.global_position,down_point.global_position,min_angle_threshold)
			down_point.global_position = (down_point_position - self.global_position).normalized()*constrained_radius + self.global_position
			
		#第一个点
		down_point.global_position = (down_point.global_position - self.global_position).normalized()*constrained_radius + self.global_position
		
	else:
		#最后的点
		#self.global_position = anchor.global_position
		pass


# 限制最小夹角，返回新的 p3
func enforce_min_angle_signed(p1: Vector2, p2: Vector2, p3: Vector2, min_angle: float) -> Vector2:
	var v1 :Vector2 = (p1 - p2).normalized()
	var v2 :Vector2 = (p3 - p2)
	var len_v2 :float = v2.length()
	var dir_v2 :Vector2 = v2.normalized()

	# 夹角 -180 ~ +180
	var angle :float = rad_to_deg(v1.angle_to(dir_v2))

	if abs(angle) < min_angle:
		# 选择正或负最小角度
		var target_angle :float= sign(angle) * min_angle
		if target_angle == 0:  # 如果完全重叠，则默认给个正方向
			target_angle = min_angle
		var adjusted_dir  :Vector2 = v1.rotated(deg_to_rad(target_angle)).normalized()
		return p2 + adjusted_dir * len_v2
	else:
		return p3

## 限制 p3 的位置(最大夹角)(0-360)
#func limit_p3(p1: Vector2, p2: Vector2, p3: Vector2, max_angle: float) -> Vector2:
	#var v1 = (p1 - p2).normalized()
	#var v2 = (p3 - p2)
	#var len_v2 = v2.length()
	#var dir_v2 = v2.normalized()
	#
	#var angle = get_angle_between(v1, dir_v2)
	#
	#if angle > max_angle:
		#var dir = sign(v1.cross(dir_v2))  # 判断旋转方向 (+1=逆时针, -1=顺时针)
		#var clamped_dir = v1.rotated(deg_to_rad(max_angle * dir)).normalized()
		#return p2 + clamped_dir * len_v2
	#else:
		#return p3
