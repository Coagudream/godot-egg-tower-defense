class_name HealthComponent
extends Node

signal health_zero()
signal health_change(health:int,current_max_health:int)

#使用call_deferred()进行赋值
@export var base_max_health :int = 0:
	set(v):
		base_max_health = v
		current_max_health = base_max_health
		health = base_max_health

var current_max_health:int:
	set(v):
		current_max_health = maxi(0,v)
		health_change.emit(health,current_max_health)

var health:int:
	set(v):
		health = clampi(v,0,current_max_health)
		health_change.emit(health,current_max_health)
		if health <= 0:
			health_zero.emit()



func take_add_health(count:int) -> void:
	health += count

func take_subtracts_health(count:int) -> void:
	health -= count

func take_add_max_health(count:int) -> void:
	current_max_health += count
	health += count

func take_subtracts_max_health(count:int) -> void:
	var value :int = current_max_health - health
	if count >= value:
		current_max_health -= count
		health -= (count-value)
	else:
		current_max_health -= count
	
