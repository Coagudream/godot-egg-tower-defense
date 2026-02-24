class_name DragLine
extends Node2D

const ARC_POINTS := 8

@onready var area_2d: Area2D = $Area2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var line_2d: Line2D = $Line2D


var targeting := false
var current_gashapon :Gashapon:
	set(v):
		current_gashapon = v
		area_2d.current_gashapon = current_gashapon

func _ready() -> void:
	#开始和结束的信号
	Events.gashapon_grag_start.connect(_on_card_aim_started)
	Events.gashapon_grag_end.connect(_on_card_aim_ended)

func _process(_delta: float) -> void:
	if not targeting:
		return
	if not current_gashapon:
		return
	area_2d.position = get_global_mouse_position() - collision_shape_2d.shape.size/2
	line_2d.points = _get_points()

func _get_points() -> Array:
	if not current_gashapon:
		return []
	var points :Array = []
	var start :Vector2= current_gashapon.global_position
	var target :Vector2 = get_local_mouse_position()
	var distance :Vector2 = (target - start)
	
	for i in range(ARC_POINTS):
		var t :float = (1.0/ARC_POINTS) *i
		var x :float = start.x + (distance.x / ARC_POINTS) *i
		var y :float = start.y + ease_out_cubic(t) * distance.y
		
		points.append(Vector2(x,y))
	points.append(target)
	
	return points

func ease_out_cubic(number:float) -> float:
	return  1.0 - pow(1.0 - number,3.0)

func _on_card_aim_started(gashapon:Gashapon) -> void:
	targeting = true
	area_2d.monitoring = true
	area_2d.monitorable = true
	current_gashapon = gashapon
	current_gashapon.is_draging =  true

func _on_card_aim_ended(_gashapon:Gashapon) -> void:
	if not current_gashapon:
		return
	reset()
	
var x:int= 0
func reset()  -> void:
	x += 1
	print(x)
	targeting = false
	line_2d.clear_points()
	area_2d.position = Vector2.ZERO
	area_2d.monitoring = false
	area_2d.monitorable = false
	current_gashapon.is_draging = false
	await get_tree().create_timer(0.02).timeout
	current_gashapon = null
