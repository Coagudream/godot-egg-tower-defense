#环绕(多个位置)
class_name RingPositionStrategy
extends BulletPositionStrategy

func generate_positions(center: Vector2, _base_direction: Vector2, count: int) -> Array[Vector2]:
	var positions: Array[Vector2] = []
	if count <= 0: return positions
	var step := 360.0 / count
	for i in count:
		var angle := i * step
		positions.append(center + Vector2(radius, 0).rotated(deg_to_rad(angle)))
	return positions
