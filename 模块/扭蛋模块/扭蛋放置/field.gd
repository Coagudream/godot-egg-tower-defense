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
@export var damage:float = 40.0
@export var radius:float = 40.0
@export var interval_time:float ##间隔时间
@export var effect_count:int = 1

func _physics_process(delta: float) -> void:
	interval_time = max(interval_time - delta, 0.0)
	if is_zero_approx(interval_time) and gashapon_data:
		scope.apply_effect( attribute_component.get_attribute_value("damage"),
							attribute_component.get_attribute_value("radius"),
							attribute_component.get_attribute_value("effect_count"),)
		interval_time = attribute_component.get_attribute_value("interval_time")


func _init_set_gashapon_data(gashapon_data_:GashaponData) -> void:
	icon.texture = gashapon_data_.visual.icon
	interval_time = gashapon_data_.stats.interval_time
	attribute_component.find_attribute("damage").set_value(gashapon_data_.stats.damage)
	attribute_component.find_attribute("interval_time").set_value(gashapon_data_.stats.interval_time)
	attribute_component.find_attribute("effect_count").set_value(gashapon_data_.stats.effect_count)
	# TODO speed可以改成speed_radius
	attribute_component.find_attribute("radius").set_value(gashapon_data_.stats.speed)
	scope = gashapon_data_.projectile_scene.instantiate()
	add_child(scope)
