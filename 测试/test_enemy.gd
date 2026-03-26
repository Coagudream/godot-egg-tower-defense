extends Enemy


func die() -> void:
	pass

func on_health_change(attribute: Attribute) -> void:
	var current_value:float = attribute.get_value()
	label.text = "%s" % -current_value
	
