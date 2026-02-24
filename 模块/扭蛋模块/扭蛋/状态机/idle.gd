extends GashaponState


func enter() -> void:
	target.rect_outline.hide.call_deferred()
	
func on_gui_inpot(_event:InputEvent) -> void:
	pass
	
func exit() -> void:
	pass
	
func on_inpot(_event:InputEvent) -> void:
	pass
	
func mouse_enter() -> void:
	transition_requested.emit(self,GashaponState.states.SELECTED)

func mouse_exit() -> void:
	pass

func post_enter() -> void:
	pass
