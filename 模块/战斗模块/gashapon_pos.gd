class_name GashaponPos
extends Node2D

@onready var attribute_component: AttributeComponent = $AttributeComponent
@onready var icon: TextureRect = %Icon

# TODO GashaponData只进行数据的初始化，实现属性系统在这里的实时修改，实现GashaponData的粒子效果
@export var gashapon_data:GashaponData:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_data = v
		position_strategy = RingPositionStrategy.new()
		movement_strategy = OrbitMovementStrategy.new(global_position)
		_init_set_gashapon_data(gashapon_data)

@export var can_attack:bool = false
@export var interval_time:float
@export var direction:Vector2

@export var count: int = 1
var position_strategy: BulletPositionStrategy ##位置生成策略（GashaponPos使用）
var movement_strategy: BulletMovementStrategy ##路径策略（Bullet使用）

var target_gashapon:Gashapon:
	set(v):
		target_gashapon = v
		if target_gashapon:
			gashapon_data = target_gashapon.gashapon_data



func _process(delta: float) -> void:
	interval_time = max(interval_time - delta, 0.0)
	if is_zero_approx(interval_time) and gashapon_data:
		fire(self.global_position,direction)
		interval_time = attribute_component.get_attribute_value("interval_time")


##每帧调用
func fire(center: Vector2, base_dir: Vector2 = Vector2.RIGHT) -> void:
	var positions :Array[Vector2] = position_strategy.generate_positions(center, base_dir, count)
	for pos in positions:
		var bullet :Node = gashapon_data.projectile_scene.instantiate() as Bullet
		bullet.global_position = pos
		bullet.direction = (pos-global_position).normalized()
		bullet.init_speed = attribute_component.get_attribute_value("speed")
		# 关键：每个子弹复制一份策略（或共享）
		bullet.movement_strategy = movement_strategy if movement_strategy else StraightMovementStrategy.new()
		get_tree().current_scene.add_child(bullet)

func _init_set_gashapon_data(gashapon_data_:GashaponData) -> void:
	icon.texture = gashapon_data_.visual.icon
	interval_time = gashapon_data_.stats.interval_time
	attribute_component.find_attribute("damage").set_value(gashapon_data_.stats.damage)
	attribute_component.find_attribute("speed").set_value(gashapon_data_.stats.speed)
	attribute_component.find_attribute("interval_time").set_value(gashapon_data_.stats.interval_time)
	attribute_component.find_attribute("pierce_count").set_value(gashapon_data_.stats.pierce_count)
	attribute_component.find_attribute("homing_strength").set_value(gashapon_data_.stats.homing_strength)
