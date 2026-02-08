class_name Gashapon
extends RigidBody2D

@onready var icon: TextureRect = %Icon

@export var gashapon_res:GashaponRes:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_res = v
		icon.texture = gashapon_res.icon

## 新的全局位置
var new_position:Vector2 = Vector2.ZERO


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:  
	if new_position != Vector2.ZERO:
		# 直接设置物理状态的位置，不会被覆盖
		state.transform.origin = new_position  # 新的全局位置
		new_position = Vector2.ZERO
