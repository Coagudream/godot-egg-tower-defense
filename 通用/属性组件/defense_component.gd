class_name DefenseComponent
extends Node


signal defense_zero()
signal defense_change(defense:int,current_max_defense:int)
#signal current_max_defense_size() 动效传递

@export var base_max_defense:int :
	set(v):
		base_max_defense = v
		current_max_defense = base_max_defense
		defense = base_max_defense

var current_max_defense:int:
	set(v):
		current_max_defense = maxi(0,v)
		defense_change.emit(defense,current_max_defense)

var defense:int:
	set(v):
		defense = clampi(v,0,current_max_defense)
		defense_change.emit(defense,current_max_defense)
		if defense <= 0:
			defense_zero.emit()


func take_add_defense(count:int) -> void:
	defense += count

func take_subtracts_defense(count:int) -> void:
	defense -= count

func take_add_max_defense(count:int) -> void:
	current_max_defense += count

func take_subtracts_max_defense(count:int) -> void:
	var value :int = current_max_defense - defense
	if count >= value:
		current_max_defense -= count
		defense -= (count-value)
	else:
		current_max_defense -= count
	
