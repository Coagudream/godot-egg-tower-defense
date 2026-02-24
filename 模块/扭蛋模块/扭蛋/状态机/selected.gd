extends GashaponState


func enter() -> void:
	target.rect_outline.show.call_deferred()

func on_gui_inpot(_event:InputEvent) -> void:
	pass
	
func exit() -> void:
	target.rect_outline.hide.call_deferred()
	
func on_inpot(event:InputEvent) -> void:
	if event is InputEventMouse and target.can_drag and not target.is_draging:
		if event is InputEventMouseMotion and Input.is_action_pressed("mouse_left"):
			transition_requested.emit(self,GashaponState.states.DRAG)
	if not target.can_drag and (event.is_action_pressed("mouse_left") or event.is_action_pressed("mouse_right")):
		self.target.apply_impulse(Vector2.UP*randi_range(150,200))

	
func mouse_enter() -> void:
	pass
	
func mouse_exit() -> void:
	transition_requested.emit(self,GashaponState.states.IDLE)
	
func post_enter() -> void:
	pass
