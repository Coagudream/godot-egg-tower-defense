class_name EnemyManager
extends Node2D


const ENEMY = preload("uid://bubxxrufj3o88")
const ENEMY_2 = preload("uid://drxtlted2e083")

@export var enemy_rect2:Rect2

var movement_strategy:EnemyMovementStrategy

func _ready() -> void:
	enemy_rect2 = Rect2(Vector2(-522,-490),Vector2(1050,50))

func _on_button_pressed() -> void:
	add_enemies(5)


func add_enemies(count:int) -> void:
	for i in count:
		add_enemy()

func add_enemy() -> void:
	var new_enemy:Node2D = ENEMY.instantiate()
	new_enemy.position = _get_random_position(enemy_rect2)
	add_child(new_enemy)

func _get_random_position(new_rect:Rect2) -> Vector2:
	var new_x :float = randf_range(new_rect.position.x,new_rect.end.x)
	var new_y :float = randf_range(new_rect.position.y,new_rect.end.y)
	return Vector2(new_x,new_y)
