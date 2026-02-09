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
@onready var gashapon_manager: Node2D = $GashaponManager
@onready var marker_group: Node2D = $MarkerGroup


var current_gasgapon:Array[Node2D]:
	get(): return gashapon_area.get_overlapping_bodies()

func _ready() -> void:
	rotation_button_x_1.end_rotation.connect(start_random)
	rotation_button_x_5.end_rotation.connect(func()-> void:start_random(3))


##随机选一个扭蛋抽
func start_random(count:int=1) -> void:
	for i in count:
		var random_gashapon:Gashapon = random_selection()
		if random_gashapon:
			random_gashapon.new_position = random_position()

##返回选一个扭蛋
func random_selection() -> Gashapon:
	if current_gasgapon.is_empty():
		return
	var new_current_gasgapon :Array[Node2D] = current_gasgapon.duplicate(true)
	for gasgapon:Node2D in new_current_gasgapon:
		if gasgapon is not Gashapon:
			return
	new_current_gasgapon.shuffle()
	return new_current_gasgapon.front()


func random_position() -> Vector2:
	var array_position:Array[Vector2]
	var target_position:Vector2
	
	for positions:Marker2D in marker_group.get_children():
		array_position.append(positions.global_position)
	
	array_position.shuffle()
	target_position = array_position[1]
	
	return target_position
