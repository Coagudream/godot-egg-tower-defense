class_name Enemy
extends RapierCharacterBody2D

@onready var hitbox: Hitbox = $Hitbox
@onready var attribute_component: AttributeComponent = $AttributeComponent
@onready var label: Label = $Label

@export var init_speed:float = 300
@export var health:float = 100
@export var initial_direction: Vector2 = Vector2.DOWN
@export var escape_direction: Vector2 = Vector2.UP
@export var movement_bounds: Rect2 = Rect2(138, 50, 1338, 756)  # 可在编辑器直接画矩形
var movement_strategy: EnemyMovementStrategy
var time_alive: float = 0.0
var player: Node2D  # 在 _ready 中获取


func _ready() -> void:
	attribute_component.find_attribute("health").set_value(health)
	attribute_component.find_attribute("speed").set_value(init_speed)
	attribute_component.find_attribute("health").attribute_changed.connect(on_health_change)
	
	if not movement_strategy:
		movement_strategy = ZigZagStrategy.new()


func _physics_process(delta: float) -> void:
	time_alive += delta
	
	var target_pos :Vector2 = get_global_mouse_position()
	
	var desired_vel :Vector2 = movement_strategy.get_desired_velocity(
		global_position,
		velocity,
		delta,
		time_alive,
		movement_bounds,
		initial_direction,
		escape_direction,
		target_pos
	)
	
	velocity = desired_vel * init_speed
	move_and_slide()
	
	# 瞬移策略特殊处理
	if movement_strategy is TeleportStrategy and velocity.length_squared() < 1.0:
		global_position = movement_bounds.position + Vector2(
			randf_range(0, movement_bounds.size.x),
			randf_range(0, movement_bounds.size.y)
		)


func on_health_change(attribute: Attribute) -> void:
	var current_value:float = attribute.get_value()
	label.text = "%s" %current_value
	if current_value <= 0 :
		die()

func die() -> void:
	Events.add_coin.emit(5)
	queue_free()
