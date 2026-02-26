class_name Scope
extends RapierArea2D
## 每个扭蛋的区域都进行继承的基类
var current_body:Array[Area2D]:
	get(): return get_overlapping_areas()


var damage_icon:Texture2D

func apply_effect(damage:float,radius:float,effect_count:int) -> void:
	var target :Hitbox= _get_current_body()
	if target:
		target.take_damage(damage)
	print("%s" %damage)
	print("%s" %radius)
	print("%s" %effect_count)

func _get_current_body() -> Hitbox:
	return current_body[0] as Hitbox if not current_body.is_empty() else null
