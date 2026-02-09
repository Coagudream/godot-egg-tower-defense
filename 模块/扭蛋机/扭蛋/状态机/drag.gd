extends GashaponState


func enter() -> void:
	Events.gashapon_grag_start.emit(target)
	target.rect_outline.show.call_deferred()

func on_gui_inpot(event:InputEvent) -> void:
	if event is InputEventMouseButton:
		transition_requested.emit(self,GashaponState.states.IDLE)

func exit() -> void:
	Events.gashapon_grag_end.emit(target)
	
	
func on_inpot(_event:InputEvent) -> void:
	pass
	
func mouse_enter() -> void:
	pass
	
func mouse_exit() -> void:
	pass
	
func post_enter() -> void:
	pass
