class_name Enemy2
extends Enemy

@onready var point: Marker2D = $"../PointManager/Point"
@onready var node_2d: Node2D = $".."

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	point.global_position = self.position

func die() -> void:
	super.die()
	node_2d.queue_free()
