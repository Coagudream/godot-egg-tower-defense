extends Sprite2D

var tween:Tween
	
func effect(time:float) -> void:
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)
	tween.tween_property(self,"self_modulate:a",0,time)
	tween.tween_callback(queue_free)
