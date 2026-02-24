class_name BattleManager
extends Node

@export var adjust_progress:float = 3.0

var current_round:int = 1:
	set(v):
		current_round = v

var current_percent : float = 0


func _physics_process(delta: float) -> void:
	Events.v_slider_add_value.emit(delta*adjust_progress)
