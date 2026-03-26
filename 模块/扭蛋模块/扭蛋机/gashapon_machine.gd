class_name GashaponMachine
extends Node2D

#TODO 不同的扭蛋机
#TODO 扭蛋--透明/不透明
#TODO 扭蛋--武器/BUFF/核心
#TODO 链接--塔防游戏功能
#TODO 不同的扭蛋机

@onready var gashapon_area: Area2D = $GashaponArea
@onready var rotation_button_x_1: RotationButton = $GashaponMachineUI2/RotationButtonX1
@onready var rotation_button_x_5: RotationButton = $GashaponMachineUI2/RotationButtonX5
@onready var marker_group: Node2D = $MarkerGroup
@onready var gashapon_manager: GashaponManager = $GashaponManager
@onready var add_gashapon: Marker2D = $AddGashapon
@onready var outed_gashapon: Node2D = $OutedGashapon

var current_can_random :bool

var current_gasgapon:Array[Node2D]:
	get(): return gashapon_area.get_overlapping_bodies()

func _ready() -> void:
	rotation_button_x_1.end_rotation.connect(start_random_selection)
	rotation_button_x_5.end_rotation.connect(func()-> void:start_random_selection(5))
	Events.sub_coin_spend_bool.connect(_set_current_can_random)
	Events.add_gashapon.connect(add_gasgapons)
	


func start_random_selection(count:int = 1) -> void:
	Events.sub_coin.emit(count)
	if current_can_random:
		var random_gasgapon: Array= gashapon_manager.get_random_selections(count)
		var new_position:Vector2 = random_position()
		for gasgapon:Gashapon in random_gasgapon:
			gasgapon.reparent.call_deferred(outed_gashapon)
			gashapon_manager.set_gashapon_posiiton(gasgapon,new_position)

func random_position() -> Vector2:
	var array_position:Array[Vector2]
	for positions:Marker2D in marker_group.get_children():
		array_position.append(positions.global_position)
	return array_position.pick_random()


func add_gasgapons(gashapon_data:GashaponData) -> void:
	var new_gashapon :Gashapon = gashapon_manager.add_gasgapons(gashapon_data)
	new_gashapon.new_position = add_gashapon.global_position
	gashapon_manager.add_child(new_gashapon)

func _set_current_can_random(is_success:bool) -> void:
	current_can_random = is_success
	
