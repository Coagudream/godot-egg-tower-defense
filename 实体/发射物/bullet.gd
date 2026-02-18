extends RapierCharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@export var init_speed: float = 100
@export var direction: Vector2


func _ready() -> void:
	velocity = direction * init_speed
	await get_tree().create_timer(5).timeout
	die()

func _process(delta: float) -> void:
	rotation = lerp_angle(rotation,velocity.angle() + PI/2,0.2)
	move_and_slide()


func die() -> void:
	queue_free()
