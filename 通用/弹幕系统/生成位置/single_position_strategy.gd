#单方向（一个位置）
class_name SinglePositionStrategy
extends BulletPositionStrategy

func generate_positions(center: Vector2, base_direction: Vector2, _count: int) -> Array[Vector2]:
	return [center + base_direction.normalized() * radius]
