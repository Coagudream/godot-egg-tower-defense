class_name DirectionSelection
extends Node2D

@onready var texture_rect: TextureRect = $TextureRect
@onready var halo: TextureRect = $Halo

const LAUNCHER = preload("uid://c3aeney71ovs6")
const FIELD = preload("uid://df0ova70gn3y6")

var gashapon: Gashapon
var launcher:Node


##发射方向变量(1.can_change_dir为true（控制）;2.赋值direction)
var can_change_dir:bool = false
var direction: Vector2:
	set(v):
		direction = v
		if can_change_dir and launcher:
			correct_rotation(direction)
			launcher.direction = direction
			

var can_select_direction:bool:
	set(v):
		can_select_direction = v
		if can_select_direction:
			texture_rect.show()

func _input(event: InputEvent) -> void:
	if event and can_select_direction and gashapon:
		match gashapon.gashapon_data.tag:
			GashaponData.Tag.AttackLaunch:make_attack_launcher(event)
			GashaponData.Tag.AttackField:make_attack_field(event)
			GashaponData.Tag.Assist:pass
		


func correct_rotation(direct:Vector2) -> void:
	texture_rect.rotation = direct.angle() + PI/4


func make_attack_field(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var new_dir :Vector2 = (get_global_mouse_position() - self.global_position).normalized()
		direction = new_dir
		correct_rotation(direction)
	if event.is_action_pressed("mouse_left"):
		halo_tween_anim()
		texture_rect.hide()
		if gashapon:
			var new_fiele :Node= FIELD.instantiate() as Field
			new_fiele.target_gashapon = gashapon
			add_child(new_fiele)
			gashapon.die()



func make_attack_launcher(event: InputEvent) -> void:
		if event is InputEventMouseMotion:
			var new_dir :Vector2 = (get_global_mouse_position() - self.global_position).normalized()
			direction = new_dir
			correct_rotation(direction)
		if event.is_action_pressed("mouse_left"):
			correct_rotation(direction)
			halo_tween_anim()
			can_select_direction = false
			if gashapon:
				launcher = LAUNCHER.instantiate() as Launcher
				launcher.target_gashapon = gashapon
				launcher.direction = direction
				add_child(launcher)
				gashapon.die()

var tween:Tween
func halo_tween_anim() -> void:
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)
	tween.parallel().tween_property(halo,"scale",Vector2(1.5,1.5),0.3)
	tween.parallel().tween_property(halo,"self_modulate:a",0,0.3)
	tween.tween_callback(halo.queue_free)
