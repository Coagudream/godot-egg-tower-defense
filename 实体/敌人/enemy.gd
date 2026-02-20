class_name Enemy
extends RapierCharacterBody2D

@onready var hitbox: Hitbox = $Hitbox
@onready var attribute_component: AttributeComponent = $AttributeComponent

@export var speed:float = 500
@export var health:float = 100

func _ready() -> void:
	attribute_component.find_attribute("health").set_value(health)
	attribute_component.find_attribute("health").attribute_changed.connect(on_health_change)
	velocity = Vector2.DOWN * speed

func _process(_delta: float) -> void:
	move_and_slide()


@onready var label: Label = $Label
func on_health_change(attribute: Attribute) -> void:
	var current_value:float = attribute.get_value()
	label.text = "%s" %current_value
	if current_value <= 0 :
		queue_free()
