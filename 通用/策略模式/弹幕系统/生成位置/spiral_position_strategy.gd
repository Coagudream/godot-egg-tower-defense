#螺旋（多个位置）
class_name SpiralPositionStrategy
extends BulletPositionStrategy

var spiral_turns: float = 2.5   # 螺旋圈数

func generate_positions(center: Vector2, _base_direction: Vector2, count: int) -> Array[Vector2]:
	var positions: Array[Vector2] = []
	if count <= 0: return positions
	for i in count:
		var t := float(i) / count
		var angle := t * spiral_turns * 360.0
		var r := radius * t
		positions.append(center + Vector2(r, 0).rotated(deg_to_rad(angle)))
	return positions
