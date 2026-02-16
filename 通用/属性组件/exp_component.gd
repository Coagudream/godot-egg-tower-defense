class_name ExpComponent
extends Node

signal lv_up(lv:int)
signal exp_change(exp:int,current_max_exp:int)

var max_lv:int = 100

var current_lv :int = 1:
	set(v):
		current_lv = clampi(v,0,max_lv)

var current_max_exp:int = 10

var current_exp :int = 0:
	set(v):
		current_exp = clampi(v,0,current_max_exp)
		exp_change.emit(current_exp,current_max_exp)
		if current_exp >= current_max_exp:
			current_lv  += 1
			current_exp = 0
			current_max_exp = 10 * int(log(current_lv)/log(10) + 1)  # TODO 修改升级算法函数
			lv_up.emit(current_lv)



func take_add_exp(count:int) -> void:
	current_exp += count
