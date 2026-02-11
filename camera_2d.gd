extends Camera2D

@export var sensitivity := 0.1
var aim_position :Vector2


func _physics_process(_delta: float) -> void:
	var target_position:Vector2 = aim_position * sensitivity
	position = position.lerp(target_position, 0.25)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MouseButton.MOUSE_BUTTON_WHEEL_UP:
			var new_zoom:Vector2 = zoom.lerp(zoom+Vector2(0.02,0.02),0.25)
			self.zoom = zoom.clamp(new_zoom,Vector2(1.37,1.37))
		if event.button_index == MouseButton.MOUSE_BUTTON_WHEEL_DOWN:
			var new_zoom:Vector2 = zoom.lerp(zoom-Vector2(0.02,0.02),0.25)
			self.zoom = zoom.clamp(Vector2(0.6,0.6),new_zoom)
