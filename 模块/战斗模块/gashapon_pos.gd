class_name GashaponPos
extends Node2D

@onready var icon: TextureRect = %Icon


# TODO GashaponData只进行数据的初始化，实现属性系统在这里的实时修改，实现GashaponData的粒子效果
@export var gashapon_data:GashaponData:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_data = v
		icon.texture = gashapon_data.visual.icon
		interval_time = gashapon_data.stats.interval_time
		


@export var can_attack:bool = false
@export var interval_time:float
@export var direction:Vector2

#var new_bullet:Node

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_left"):
		gashapon_data.interval_time = 0.1


var target_gashapon:Gashapon:
	set(v):
		target_gashapon = v
		if target_gashapon:
			gashapon_data = target_gashapon.gashapon_data


func _process(delta: float) -> void:
	interval_time = max(interval_time - delta, 0.0)
	if is_zero_approx(interval_time) and gashapon_data:
		gashapon_data.stats.direction = direction
		var new_bullet = gashapon_data.projectile_scene.instantiate()
		#new_bullet.sprite_2d.texture  = gashapon_data.visual.icon
		new_bullet.init_speed = gashapon_data.stats.speed
		new_bullet.direction  = direction
		add_child(new_bullet)
		interval_time = gashapon_data.stats.interval_time
