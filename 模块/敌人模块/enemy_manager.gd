class_name EnemyManager
extends Node2D

const ENEMY = preload("uid://bubxxrufj3o88")

var movement_strategy:EnemyMovementStrategy

func add_enemy() -> void:
	var new_enemy:Node = ENEMY.instantiate() as Enemy
	new_enemy.speed = 100
	add_child(new_enemy)


func _on_button_pressed() -> void:
	add_enemy()
