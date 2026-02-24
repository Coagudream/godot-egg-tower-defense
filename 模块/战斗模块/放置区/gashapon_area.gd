class_name GashaponArea
extends RapierArea2D

@onready var direction_selection_manager: Node2D = $DirectionSelectionManager

const DIRECTION_SELECTION :PackedScene = preload("uid://dnx33p25vvuj")

var gashapon:Gashapon
var new_direction_node:Node

func _on_area_entered(area: Area2D) -> void:
	if area is LineArea2D:
		gashapon = area.current_gashapon
		new_direction_node = DIRECTION_SELECTION.instantiate()
		direction_selection_manager.add_child(new_direction_node)

func _on_area_exited(_area: Area2D) -> void:
	if new_direction_node:
		new_direction_node.queue_free()
		gashapon = null

func _input(event: InputEvent) -> void:
	var mouse_position:Vector2 = get_global_mouse_position()
	if event.is_action_released("mouse_left") and new_direction_node and gashapon:
		if not gashapon: 
			return
		new_direction_node.global_position = mouse_position
		new_direction_node.can_select_direction = true
		new_direction_node.gashapon = gashapon
		new_direction_node = null
		gashapon = null
		force_refresh_area(self)
		
	if event.is_action_pressed("mouse_right") and new_direction_node:
		new_direction_node.queue_free()
		gashapon = null
		force_refresh_area(self)

func _process(_delta: float) -> void:
	if gashapon and new_direction_node:
		new_direction_node.global_position = get_global_mouse_position()


# 强制刷新 Area2D 的重叠状态与内部计数  
func force_refresh_area(area: Area2D) -> void:  
	if not area.monitoring:  
		push_warning("Area2D monitoring is already disabled.")
		return  
	area.set_monitoring(false)  
	area.set_monitoring(true)  # 重新启用会重建内部状态
