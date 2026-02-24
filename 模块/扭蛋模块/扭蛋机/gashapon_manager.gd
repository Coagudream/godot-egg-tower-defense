class_name GashaponManager
extends Node2D

const GASHAPON = preload("uid://qcjveegps2ap")

var current_gasgapons:Array[Node]:
	get(): return get_children()



func add_gasgapons(gashapon_data:GashaponData) -> Gashapon:
	var new_gasgapons:Node = GASHAPON.instantiate() as Gashapon
	new_gasgapons.gashapon_data = gashapon_data
	return new_gasgapons

##随机选count个扭蛋抽
func get_random_selections(count:int=1) -> Array:
	var random_gashapons:Array[Gashapon]
	for i in count:
		if get_all_gashapons_size() <= count:
			return current_gasgapons
		else:
			var random_gashapon:Gashapon = _get_random_selection()
			if random_gashapon:
				while random_gashapons.has(random_gashapon) :
					if  random_gashapon == null:
						break
					random_gashapon = _get_random_selection()
				random_gashapons.append(random_gashapon)
	return random_gashapons


##随机返回选一个扭蛋
func _get_random_selection() -> Gashapon:
	if current_gasgapons.is_empty():
		return null
	for gasgapon:Node2D in current_gasgapons:
		if gasgapon is not Gashapon:
			return null
	
	return current_gasgapons.pick_random()


##随机返回选一个扭蛋
func get_all_gashapons_size() -> int:
	return current_gasgapons.size()

##设置扭蛋位置
func set_gashapon_posiiton(gashapon:Gashapon,new_position:Vector2) -> void:
	if not is_instance_valid(gashapon):
		return
	gashapon.new_position = new_position
