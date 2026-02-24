extends Control


func _on_start_pressed() -> void:
	SceneManager.change_scene("res://main.tscn")


func _on_continue_pressed() -> void:
	pass # Replace with function body.


func _on_set_pressed() -> void:
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	get_tree().quit()
