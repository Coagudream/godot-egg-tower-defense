class_name CoinManager
extends PanelContainer

@onready var label: Label = $MarginContainer/HBoxContainer/Label

@export var init_value:int = 0:
	set(v):
		init_value = v
		_add_value(init_value)

var current_value_count:int:
	set(v):
		current_value_count = clampi(v,0,9999999)
		label.text = "%s" %current_value_count

var awita_time:float = 0.5

var true_value_count:int:
	set(v):
		true_value_count = clampi(v,0,9999999)


# TODO 好的添加声音

func _ready() -> void:
	true_value_count = current_value_count
	label.text = "%s" %current_value_count
	Events.add_coin.connect(_add_value)
	Events.sub_coin.connect(_reduce_value)
	
	

#====================>修改数据
func _add_value(count:int) -> void:
	_count_add_tween(count)
	true_value_count += count

func _reduce_value(count:int) -> void:
	if count > true_value_count:
		Events.sub_coin_fail.emit()
		return
	_count_reduce_tween(count)
	true_value_count -= count
	Events.sub_coin_success.emit()

#====================>动画
func _count_add_tween(count:int) -> void:
	
	if  current_value_count != true_value_count:
		current_value_count = true_value_count
	
	var tween:Tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(self,"current_value_count",current_value_count+count,1)

func _count_reduce_tween(count:int) -> void:
	
	if current_value_count != true_value_count :
		current_value_count = true_value_count
	
	var tween:Tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(self,"current_value_count",current_value_count-count,1)
