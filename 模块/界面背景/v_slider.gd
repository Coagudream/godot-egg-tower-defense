extends VSlider

@onready var label: Label = $Label

var current_percent:float:
	set(v):
		current_percent = v
		label.text = "%s" %int(current_percent) + "%"
		


func _ready() -> void:
	Events.v_slider_add_value.connect(add_value)
	value = 0

func add_value(v:float) -> void:
	value += v/float(100.0)
	_set_percent(value)

func _set_percent(v:float) -> void:
	current_percent = v/max_value*100
	if v >= max_value:
		Events.v_slider_max_value.emit()
		value = 0
