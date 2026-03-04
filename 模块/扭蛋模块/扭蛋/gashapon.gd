class_name Gashapon
extends RigidBody2D

@onready var icon: TextureRect = %Icon
@onready var panel: Panel = $GashaponUI/Panel
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var margin_container: MarginContainer = $GashaponUI/MarginContainer
@onready var rect_outline: TextureRect = $GashaponUI/RectOutline
@onready var shadow: Panel = $Shadow
@onready var gashapon_state_machine: GashaponStateMachine = $GashaponStateMachine


const BUMP = preload("uid://clja40y04hpec")
const COMMON = preload("uid://b2qen7c8eltoj")
const EPIC = preload("uid://ced1n1mpwq0qs")
const RARE = preload("uid://dqkp0oqo6xoun")
const UNIQUE = preload("uid://mcoeh1fspgae")

static var is_draging:bool = false

@export var gashapon_data:GashaponData:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_data = v
		margin_container.gashapon_data = gashapon_data
		icon.texture = gashapon_data.visual.icon
		_set_theme(gashapon_data.rarity)

## 能否拖拽
var can_drag:bool = true

## 新的全局位置
var new_position:Vector2 = Vector2.ZERO
var max_sound_time:float = 0.5
var can_sound_time:bool = false

func _ready() -> void:
	gashapon_state_machine.set_all_state(self)


func _on_margin_container_mouse_entered() -> void:
	gashapon_state_machine.mouse_enter()

func _on_margin_container_mouse_exited() -> void:
	gashapon_state_machine.mouse_exit()

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	gashapon_state_machine.on_inpot(event)

func _on_margin_container_gui_input(event: InputEvent) -> void:
	gashapon_state_machine.on_gui_inpot(event)


func _on_body_entered(body: Node) -> void:
	if body is Gashapon and can_sound_time:
		body.can_sound_time = false
		if get_contact_count() == 1:
			can_sound_time = false
			# TODO 声音
			#SfxManager.play_offect(BUMP)


##设置稀有度主题
func _set_theme(tag:GashaponData.Rarity) -> void:
	match tag:
		GashaponData.Rarity.Common:
			panel.set("theme_override_styles/panel",COMMON)
		GashaponData.Rarity.Rare:
			panel.set("theme_override_styles/panel",RARE)
		GashaponData.Rarity.Epic:
			panel.set("theme_override_styles/panel",EPIC)
		GashaponData.Rarity.Unique:
			panel.set("theme_override_styles/panel",UNIQUE)
		_:
			pass

## 设置物理处理函数
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:  
	if new_position != Vector2.ZERO:
		# 直接设置物理状态的位置，不会被覆盖
		state.transform.origin = new_position  # 新的全局位置
		new_position = Vector2.ZERO

## 处理阴影
func  _physics_process(delta: float) -> void:
	shadow.rotation =- self.rotation
	max_sound_time -= delta
	if max_sound_time <= 0:
		max_sound_time = randf_range(0.3,2)
		can_sound_time = true



func die() -> void:
	queue_free()
