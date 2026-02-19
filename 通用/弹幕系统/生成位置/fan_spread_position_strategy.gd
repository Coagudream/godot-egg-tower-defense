#散弹(多个位置)
class_name FanSpreadPositionStrategy
extends BulletPositionStrategy

var spread_angle: float = 60


func generate_positions(center: Vector2, base_direction: Vector2, count: int) -> Array[Vector2]:
	var positions: Array[Vector2] = []
	if count <= 0: return positions
	if count == 1:
		positions.append(center + base_direction.normalized() * radius)
		return positions

	var half := spread_angle / 2.0
	var step := spread_angle / (count - 1)
	for i in count:
		var angle := -half + i * step
		var dir := base_direction.rotated(deg_to_rad(angle)).normalized()
		var pos := center + dir * radius
		if random_offset > 0.0:
			pos += Vector2(randf_range(-random_offset, random_offset), randf_range(-random_offset, random_offset))
		positions.append(pos)
	return positions
