class_name RingIndicator
extends VBoxContainer

@onready var color_rect: ColorRect = %ColorRect
@onready var panel: Panel = %Panel
@onready var min_value: Label = $HBoxContainer/MinValue
@onready var current_value: Label = %CurrentValue
@onready var current_max_value: Label = $HBoxContainer/CurrentMaxValue
@onready var texture_rect: TextureRect = %TextureRect
@onready var group: CenterContainer = $RingIndicator/Group
@onready var attribute_component: AttributeComponent = $AttributeComponent

@export var init_health:float
@export var init_max_health:float
@export var gradient:GradientTexture1D
@export var texture:Texture2D

var tween_scale:Tween

var max_value: float:
	set(v):
		max_value = v
		current_max_value.text = "%s" % int(max_value)

var value: float:
	set(v):
		value = clampf(v,0,max_value)
		if not is_node_ready():
			await ready
		var proportion:float = value/max_value * 0.68
		color_rect.material.set_shader_parameter("value",proportion)
		current_value.text = "%s" %int(value)
		if value >= max_value/2:
			panel.rotation_degrees = 127-(max_value-value)/(max_value/2)*127
		else :
			panel.rotation_degrees = value/(max_value/2) * 127 -127

func _ready() -> void:
	if not is_node_ready():
			await ready
	await get_tree().process_frame
	color_rect.material.set_shader_parameter("gradient",gradient)
	texture_rect.texture = texture
	min_value.text = "0"
	panel.pivot_offset = panel.size/2
	panel.rotation_degrees = 127
	group.pivot_offset = group.size/2
	_set_init_value()
	_set_attribute_value_signal()

func _on_panel_gui_input(event: InputEvent) -> void:
	var mouse_left :=event.is_action_pressed("mouse_left")
	if mouse_left:
		if tween_scale and tween_scale.is_running():
			tween_scale.kill()
		tween_scale = create_tween()
		tween_scale.tween_property(group,"scale",Vector2(1.2,1.0),0.15).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
		tween_scale.tween_property(group,"scale",Vector2(1.0,1.0),0.07).set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)

func _set_init_value() -> void:
	attribute_component.find_attribute("max_health").set_value(init_max_health)
	attribute_component.find_attribute("health").set_value(init_health)
	

func _set_attribute_value_signal() -> void:
	attribute_component.find_attribute("max_health").attribute_changed.connect(
		func(attribute:Attribute) -> void:max_value = attribute.get_value())
	
	attribute_component.find_attribute("health").attribute_changed.connect(
		func(attribute:Attribute) -> void:value = attribute.get_value())
	
	
