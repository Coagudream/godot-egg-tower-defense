class_name Hurtbox extends RapierArea2D

signal hurted
var damage: float

func _ready() -> void:
	area_entered.connect(on_area_entered)

func on_area_entered(area: Area2D) -> void:
	if not area is Hitbox:
		return
	if area.has_method("take_damage"):
		area.take_damage(damage)
		hurted.emit()
	else:
		return
