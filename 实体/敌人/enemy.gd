class_name Enemy
extends RapierCharacterBody2D

@export var speed:float = 500

func _ready() -> void:
	velocity = Vector2.DOWN * speed

func _process(delta: float) -> void:
	move_and_slide()
