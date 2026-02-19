class_name Bullet
extends RapierCharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@export var init_speed: float
@export var direction: Vector2

var movement_strategy: BulletMovementStrategy
var time_alive: float = 0.0

func _process(delta: float) -> void:
	rotation = lerp_angle(rotation,velocity.angle() + PI/2,0.2)
	move_and_slide()


func _ready() -> void:
	velocity = direction * init_speed
	
	die()


func _physics_process(delta: float) -> void:
	time_alive += delta
	
	if movement_strategy:
		direction = movement_strategy.get_desired_direction(global_position,direction * init_speed,time_alive,delta,
		get_tree().get_first_node_in_group("player").global_position if has_node("/root/Main/Player") else Vector2.INF)
	# 这里可以传入玩家位置（上面）
	velocity = direction * init_speed



func die() -> void:
	await get_tree().create_timer(5).timeout
	queue_free()
