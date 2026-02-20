@abstract
class_name BulletPositionStrategy
extends RefCounted


var radius: float = 36
var random_offset: float = 0.0

@abstract
## 生成初始位置
func generate_positions(center: Vector2, base_direction: Vector2, count: int) -> Array[Vector2]
