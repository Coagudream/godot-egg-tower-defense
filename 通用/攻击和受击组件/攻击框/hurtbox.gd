class_name Hurtbox extends RapierArea2D

signal hurted

var damage: float

func _ready() -> void:
	area_entered.connect(on_area_entered)

func on_area_entered(area: Hitbox) -> void:
	if not area and not area is Hitbox:
		return
	
	area.take_damage(damage)
	
	hurted.emit()
