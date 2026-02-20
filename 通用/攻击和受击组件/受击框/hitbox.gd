class_name Hitbox extends RapierArea2D

@export var target:Enemy

func take_damage(damage:float) -> void:
	target.attribute_component.find_attribute("health").sub(damage)
