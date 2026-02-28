class_name Scope
extends RapierArea2D

signal ui_tip(value:float)

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var radius_tex: Sprite2D = $Radius

## 每个扭蛋的区域都进行继承的基类
var current_body:Array[Area2D]:
	get(): return get_overlapping_areas()

var damage_icon:Texture2D
var hit_effect:Node
var current_radius:float = 0

func apply_effect(damage:float,radius:float,effect_count:int,interval_time:float) -> void:
	_set_radius(radius)
	if current_body.is_empty():
		return
	var targets :Array[Area2D]
	if effect_count > current_body.size():
		targets = current_body as Array[Area2D]
	else:
		for count in range(effect_count):
			targets.append(current_body.get(count) as Hitbox)
	for target in targets:
		var target_position:Vector2 = target.global_position
		if hit_effect and target:
			var new_hit_effect :Node = hit_effect.duplicate()
			new_hit_effect.global_position = target_position
			new_hit_effect.rotation = (target_position-global_position).normalized().angle() + PI/2 +randf_range(-1,1)
			ui_tip.emit(new_hit_effect.rotation)
			add_child(new_hit_effect)
			new_hit_effect.effect(interval_time)
		target.take_damage(damage)


var tween_ui:Tween
func _set_radius(radius:float) -> void:
	if current_radius == radius:
		return
	else:
		collision_shape_2d.shape.radius = radius
		if tween_ui and tween_ui.is_running():
			tween_ui.kill()
		tween_ui = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)
		tween_ui.parallel().tween_property(radius_tex,"texture:width",radius*2,0.5)
		tween_ui.parallel().tween_property(radius_tex,"texture:height",radius*2,0.5)
		tween_ui.parallel().tween_callback(func()->void:radius_tex.material.set_shader_parameter("radius",radius))
		current_radius = radius
