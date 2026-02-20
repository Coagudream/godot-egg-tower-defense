class_name ObjectPool
extends Node

@export var projectile_scene: PackedScene
@export var initial_size := 400
@export var max_size := 1500

var pool: Array[Target] = []
var active_count := 0


func _ready() -> void:
	if not projectile_scene:
		push_error(" projectile_scene 未设置！")
		return
	
	for i in initial_size:
		var target: Target = projectile_scene.instantiate() as Target
		target.pool = self   # 让子弹认识池子
		target.reset()       # 确保初始干净
		add_child(target)    # 统一加到池子节点下（推荐）
		target.visible = false
		pool.append(target)


func get_target(value:Variant) -> Target:
	
	var target: Target = null
	
	# 找闲置的（从尾部找更快，pop_back O(1)）
	while pool.size() > 0:
		var candidate :Variant = pool.pop_back()
		if not candidate.visible:  # 或 !candidate.is_active
			target = candidate
			break
	
	# 池子空了 → 扩容
	if not target and pool.size() + active_count < max_size:
		target = projectile_scene.instantiate() as Target
		target.pool = self
		target.reset()
		add_child(target)
		pool.append(target)  # 新创建的先放池里
	
	if target:
		active_count += 1
		
		
		## 这里设置所有自定义参数
		
		
		target.activate(value)
	return target


func release_target(target: Target) -> void:
	if not target or not target in pool: return
	
	active_count -= 1
	target.reset()           # 关键！归还前重置
	pool.append(target)      # 放回池尾（LIFO 方式）
