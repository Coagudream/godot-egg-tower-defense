class_name Launcher
extends Node2D

@onready var attribute_component: AttributeComponent = $AttributeComponent
@onready var icon: TextureRect = %Icon
@onready var panel_container: PanelContainer = $PanelContainer

enum CREATION_POSITION {
	Single,
	FanSpread,
	Ring,
	Spiral,
}

enum CREATION_MOVEMENT {
	Straight,
	Homing,
	Orbit,
	SinusWave,
	Spiral
}

@export var can_attack:bool = false ##能不能攻击 
@export var interval_time:float ##间隔时间
@export var direction:Vector2 ##方向    来自DirectionSelection赋值

@export var count: int = 3 ##多个位置策略生成点个数
var position_strategy: BulletPositionStrategy ##位置生成策略（Launcher使用）
var movement_strategy: BulletMovementStrategy ##路径策略（Bullet使用）

@export var creation_position:CREATION_POSITION = CREATION_POSITION.FanSpread: ##（自定义）
	set(v):
		creation_position = v
		set_pos_move_strategy.call_deferred(creation_position,creation_movement)
@export var creation_movement:CREATION_MOVEMENT = CREATION_MOVEMENT.Straight: ##（自定义）
	set(v):
		creation_movement = v
		set_pos_move_strategy.call_deferred(creation_position,creation_movement)
		
@export var gashapon_data:GashaponData:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_data = v
		set_pos_move_strategy(creation_position,creation_movement)
		_init_set_gashapon_data(gashapon_data)

var target_gashapon:Gashapon:
	set(v):
		target_gashapon = v
		if target_gashapon:
			gashapon_data = target_gashapon.gashapon_data

func _physics_process(delta: float) -> void:
	interval_time = max(interval_time - delta, 0.0)
	if is_zero_approx(interval_time) and gashapon_data:
		fire(self.global_position,direction)
		interval_time = attribute_component.get_attribute_value("interval_time")

##每帧调用（变量设置）
func fire(center: Vector2, base_dir: Vector2 = Vector2.RIGHT) -> void:
	var positions :Array[Vector2] = position_strategy.generate_positions(center, base_dir, int(attribute_component.get_attribute_value("count")))
	for pos in positions:
		var bullet :Node = gashapon_data.projectile_scene.instantiate() as Bullet
		bullet.global_position = pos
		bullet.icon = gashapon_data.visual.icon
		bullet.direction = (pos-global_position).normalized() #这里进行了防御性编程（添加默认值）
		bullet.wheal = gashapon_data.visual.particle_trail.instantiate() if gashapon_data.visual.particle_trail else Node.new()
		bullet.movement_strategy = movement_strategy if movement_strategy else StraightMovementStrategy.new()
		bullet.init_speed = attribute_component.get_attribute_value("speed")
		bullet.damage = attribute_component.get_attribute_value("damage")
		get_tree().current_scene.add_child(bullet)

func _init_set_gashapon_data(gashapon_data_:GashaponData) -> void:
	icon.texture = gashapon_data_.visual.icon
	panel_container.rotation = direction.angle() + PI/2
	interval_time = gashapon_data_.stats.interval_time
	attribute_component.find_attribute("damage").set_value(gashapon_data_.stats.damage)
	attribute_component.find_attribute("speed").set_value(gashapon_data_.stats.speed)
	attribute_component.find_attribute("interval_time").set_value(gashapon_data_.stats.interval_time)
	attribute_component.find_attribute("effect_count").set_value(gashapon_data_.stats.effect_count)
	attribute_component.find_attribute("homing_strength").set_value(gashapon_data_.stats.homing_strength)
	attribute_component.find_attribute("count").set_value(count)

func set_pos_move_strategy(pos_strategy:CREATION_POSITION, move_strategy:CREATION_MOVEMENT) -> void:
	match pos_strategy:
		CREATION_POSITION.Single: position_strategy = SinglePositionStrategy.new()
		CREATION_POSITION.FanSpread: position_strategy = FanSpreadPositionStrategy.new()
		CREATION_POSITION.Ring: position_strategy = RingPositionStrategy.new()
		# TODO SpiralPositionStrategy有BUG
		CREATION_POSITION.Spiral: position_strategy = SpiralPositionStrategy.new()
	match move_strategy:
		CREATION_MOVEMENT.Straight: movement_strategy = StraightMovementStrategy.new()
		CREATION_MOVEMENT.Homing: movement_strategy = HomingMovementStrategy.new()
		CREATION_MOVEMENT.Orbit: movement_strategy = OrbitMovementStrategy.new(global_position)
		CREATION_MOVEMENT.SinusWave: movement_strategy = SinusWaveMovementStrategy.new(direction)
		CREATION_MOVEMENT.Spiral: movement_strategy = SpiralMovementStrategy.new()
	
