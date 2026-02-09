class_name ConveyorBelt
extends Node2D

@onready var impulse: Area2D = %Impulse
@onready var force: Area2D = $Force

const F:float = 650.00

func _on_impulse_body_entered(body: Node2D) -> void:
	if body is Gashapon:
		body.apply_impulse(Vector2.LEFT*F)


func _on_force_body_entered(body: Node2D) -> void:
	if body is Gashapon:
		body.can_drag = true


func _physics_process(delta: float) -> void:
	for body in force.get_overlapping_bodies():
		if body is not Gashapon:
			return
		body.apply_force(Vector2.LEFT*F*10*delta)
		
	for body in impulse.get_overlapping_bodies():
		if body is not Gashapon:
			return
		body.apply_force(Vector2.LEFT*F*10*delta)
