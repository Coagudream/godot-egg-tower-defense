extends GashaponRes

const SWORD = preload("uid://dtvmi6s7nagsm")

func apply_effect() -> void:
	var new_sword := SWORD.instantiate()
	new_sword.global_position = node.global_position
	new_sword.direction = direction
	new_sword.z_index = 0
	node.get_tree().root.add_child(new_sword)
