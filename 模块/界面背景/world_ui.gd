extends Control

@onready var game_ui_1: Panel = $Control/Mark/GameUI1

var tween_position:Tween

func _ready() -> void:
	Events.request_open_wood_ui.connect(open_wood_ui)
	Events.request_close_wood_ui.connect(close_wood_ui)
	

func open_wood_ui() -> void:
	if tween_position and tween_position.is_running():
		tween_position.kill()
	tween_position = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tween_position.parallel().tween_property(game_ui_1,"position",Vector2(1220.0,0.0),0.5)



func close_wood_ui() -> void:
	if tween_position and tween_position.is_running():
		tween_position.kill()
	tween_position = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tween_position.parallel().tween_property(game_ui_1,"position",Vector2(0.0,0.0),0.5)
