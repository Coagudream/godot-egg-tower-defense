class_name Bullet
extends RapierCharacterBody2D

@onready var hurtbox: Hurtbox = $Hurtbox
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var particle: Node2D = $Particle

@export var init_speed: float = 500
@export var direction: Vector2 = Vector2.ZERO

var movement_strategy: BulletMovementStrategy
var time_alive: float = 0.0
var icon:Texture2D
var damage:float = 1.0
var wheal:Node

func _process(delta: float) -> void:
	rotation = lerp_angle(rotation,velocity.angle() + PI/2,0.2)
	


func _ready() -> void:
	velocity = direction * init_speed
	sprite_2d.texture = icon
	hurtbox.damage = damage
	hurtbox.hurted.connect(_on_hurted)
	particle.add_child(wheal)
	die()



func _physics_process(delta: float) -> void:
	time_alive += delta
	
	if movement_strategy:
		direction = movement_strategy.get_desired_direction(global_position,direction * init_speed,time_alive,delta,
		get_global_mouse_position())
	# 这里可以传入玩家位置（上面）
	velocity = direction * init_speed
	move_and_slide()

func _on_hurted() -> void:
	queue_free()

func die() -> void:
	await get_tree().create_timer(5).timeout
	queue_free()
