class_name DirectionSelection
extends Node2D

@onready var texture_rect: TextureRect = $TextureRect

const GASHAPON_POS :PackedScene= preload("uid://c3aeney71ovs6")

var gashapon: Gashapon
var new_gashapon_pos:Node


##发射方向变量(1.can_change_dir为true（控制）;2.赋值direction)
var can_change_dir:bool = false
var direction: Vector2:
	set(v):
		direction = v
		if can_change_dir and new_gashapon_pos:
			correct_rotation(direction)
			new_gashapon_pos.direction = direction
			

var can_select_direction:bool:
	set(v):
		can_select_direction = v
		if can_select_direction:
			texture_rect.show()

func _input(event: InputEvent) -> void:
	if event and can_select_direction:
		if event is InputEventMouseMotion:
			var new_dir :Vector2 = (get_global_mouse_position() - self.global_position).normalized()
			direction = new_dir
			correct_rotation(direction)
		if event.is_action_pressed("mouse_left"):
			correct_rotation(direction)
			can_select_direction = false
			if gashapon:
				new_gashapon_pos = GASHAPON_POS.instantiate() as GashaponPos
				new_gashapon_pos.target_gashapon = gashapon
				new_gashapon_pos.direction = direction
				add_child(new_gashapon_pos)
				gashapon.die()

func correct_rotation(direct:Vector2) -> void:
	texture_rect.rotation = direct.angle() + PI/4

func _process(_delta: float) -> void:
	if can_change_dir:
		pass
