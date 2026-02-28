class_name Field
extends Node2D

@onready var attribute_component: AttributeComponent = $AttributeComponent
@onready var panel_container: PanelContainer = $PanelContainer
@onready var icon: TextureRect = %Icon

@export var gashapon_data:GashaponData:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_data = v
		_init_set_gashapon_data(gashapon_data)

var target_gashapon:Gashapon:
	set(v):
		target_gashapon = v
		if target_gashapon:
			gashapon_data = target_gashapon.gashapon_data

@export var scope :Scope
var ui_tip:float
var tween:Tween

@export var interval_time:float ##间隔时间
@export var effect_count:int = 1

func _physics_process(delta: float) -> void:
	interval_time = max(interval_time - delta, 0.0)
	if is_zero_approx(interval_time) and gashapon_data:
		if gashapon_data.visual.hit_effect:
			scope.hit_effect = gashapon_data.visual.hit_effect.instantiate()
		scope.apply_effect( attribute_component.get_attribute_value("damage"),
							attribute_component.get_attribute_value("radius"),
							int(attribute_component.get_attribute_value("effect_count")),
							attribute_component.get_attribute_value("interval_time"))
		play_ui_tween()
		interval_time = attribute_component.get_attribute_value("interval_time")


func _init_set_gashapon_data(gashapon_data_:GashaponData) -> void:
	icon.pivot_offset_ratio = Vector2(0.5,0.5)
	icon.texture = gashapon_data_.visual.icon
	interval_time = gashapon_data_.stats.interval_time
	attribute_component.find_attribute("damage").set_value(gashapon_data_.stats.damage)
	attribute_component.find_attribute("interval_time").set_value(gashapon_data_.stats.interval_time)
	attribute_component.find_attribute("effect_count").set_value(gashapon_data_.stats.effect_count)
	# TODO speed可以改成speed_radius
	attribute_component.find_attribute("radius").set_value(gashapon_data_.stats.speed)
	scope = gashapon_data_.projectile_scene.instantiate() as Scope
	scope.ui_tip.connect(func(value:float) -> void: ui_tip = value)
	add_child(scope)


func play_ui_tween() -> void:
	if ui_tip:
		play_extreme_bounce(ui_tip)


func play_extreme_bounce(rota:float) -> void:
	if tween and tween.is_running():
		tween.kill()
	
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	
	tween.parallel().tween_property(icon,"rotation",rota,attribute_component.get_attribute_value("interval_time")*0.1)
	tween.tween_property(icon, "scale", Vector2(0.8, 1.3),attribute_component.get_attribute_value("interval_time")*0.3)
	tween.tween_property(icon, "scale", Vector2(1.2, 0.8),attribute_component.get_attribute_value("interval_time")*0.2)
	tween.tween_property(icon, "scale", Vector2(0.9, 1.1),attribute_component.get_attribute_value("interval_time")*0.2)
	tween.tween_property(icon, "scale", Vector2.ONE,attribute_component.get_attribute_value("interval_time")*0.2)
