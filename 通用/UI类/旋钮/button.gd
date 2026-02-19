@tool
class_name RotationButton
extends Panel

@onready var panel_3: Panel = $Panel3
@onready var texture_rect: TextureRect = $Panel3/TextureRect

## 开始点击旋转
signal start_rotating
## 结束点击旋转，发生效果
signal end_rotation
## 能否点击旋转
var can_rotation:bool = true
# TODO 与数值（钱数）挂钩

var tween_rotation:Tween

@export var texture_button:Texture2D:
	set(v):
		texture_button = v
		if not is_node_ready():
			await ready
		texture_rect.texture = texture_button

@export_range(0,360) var rotation_value


func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_left") and can_rotation:
		start_rotating.emit()
		_rotation_anim()
		#TODO 判断can_rotation的值


func _on_mouse_entered() -> void:
	pass # Replace with function body.


func _on_mouse_exited() -> void:
	pass # Replace with function body.


func _rotation_anim() -> void:
	if tween_rotation and tween_rotation.is_running():
		tween_rotation.kill()
	tween_rotation = create_tween()
	tween_rotation.tween_property(panel_3,"rotation_degrees",rotation_value,0.2)
	tween_rotation.tween_callback(func()->void:panel_3.rotation = 0)
	tween_rotation.tween_callback(func()->void:end_rotation.emit())
