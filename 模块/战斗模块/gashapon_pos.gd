class_name GashaponPos
extends Node2D

@onready var icon: TextureRect = %Icon


@export var gashapon_res:GashaponRes:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_res = v
		gashapon_res.node = self
		icon.texture = gashapon_res.icon
		effect_interval_time = gashapon_res.effect_interval_time


@export var can_attack:bool = false
@export var effect_interval_time:float
@export var direction:Vector2

var target_gashapon:Gashapon:
	set(v):
		target_gashapon = v
		if target_gashapon:
			gashapon_res = target_gashapon.gashapon_res


func _process(delta: float) -> void:
	effect_interval_time = max(effect_interval_time - delta, 0.0)
	if is_zero_approx(effect_interval_time) and gashapon_res:
		gashapon_res.direction = direction
		gashapon_res.apply_effect()
		effect_interval_time = gashapon_res.effect_interval_time
