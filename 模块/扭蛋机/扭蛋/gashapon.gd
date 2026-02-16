class_name Gashapon
extends RigidBody2D

const COMMON = preload("uid://b2qen7c8eltoj")
const EPIC = preload("uid://ced1n1mpwq0qs")
const RARE = preload("uid://dqkp0oqo6xoun")
const UNIQUE = preload("uid://mcoeh1fspgae")

@onready var icon: TextureRect = %Icon
@onready var panel: Panel = $GashaponUI/Panel
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var gashapon_state_machine: GashaponStateMachine = $GashaponStateMachine
@onready var rect_outline: TextureRect = $GashaponUI/RectOutline
@onready var shadow: Panel = $Shadow

static var is_draging:bool = false

var can_drag:bool = false


## 新的全局位置
var new_position:Vector2 = Vector2.ZERO

@export var gashapon_res:GashaponRes:
	set(v):
		if not is_node_ready():
			await ready
		gashapon_res = v
		icon.texture = gashapon_res.icon
		_set_theme(gashapon_res.rarity)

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


##设置稀有度主题
func _set_theme(tag:GashaponRes.Rarity) -> void:
	match tag:
		GashaponRes.Rarity.Common:
			panel.set("theme_override_styles/panel",COMMON)
		GashaponRes.Rarity.Rare:
			panel.set("theme_override_styles/panel",RARE)
		GashaponRes.Rarity.Epic:
			panel.set("theme_override_styles/panel",EPIC)
		GashaponRes.Rarity.Unique:
			panel.set("theme_override_styles/panel",UNIQUE)
		_:
			pass

## 设置物理处理函数
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:  
	if new_position != Vector2.ZERO:
		# 直接设置物理状态的位置，不会被覆盖
		state.transform.origin = new_position  # 新的全局位置
		new_position = Vector2.ZERO


func  _physics_process(_delta: float) -> void:
	shadow.rotation =- self.rotation

func die() -> void:
	queue_free()
