class_name Target
extends Node2D   # 或 Area2D / CharacterBody2D 等，根据你的实际基类

# ── 暴露给外部设置的属性（或直接 public，根据习惯）
# 内部状态（如果有）



# 引用池（推荐用 Autoload 或信号，这里简单用直接引用）
var pool:ObjectPool = null   # 会在 get_bullet 时设置


func _ready() -> void:
	# 如果你希望子弹一开始就不可见/不处理
	visible = false
	set_process(false)
	set_physics_process(false)
	# 如果有碰撞体，可以在这里 disable： $CollisionShape2D.disabled = true


# 重置所有“可变”状态到初始/安全值
func reset() -> void:
	global_position = Vector2.ZERO       # 或 Vector2(-9999, -9999)
	rotation = 0
	
	#重置暴露给外部设置的变量重置（防御性编程）
	
	
	# 非常重要：重新启用处理（如果之前关了）
	visible = false                      # 先隐藏
	set_process(false)
	set_physics_process(false)


# 激活时由 Pool 调用（也可以合并到 reset 里，但分开更清晰）
func activate(value:Variant) -> void:
	reset()   # 先重置一次，确保干净
	
	#设置target的内部各种变量
	
	
	
	if has_node("CollisionShape2D"):
		$CollisionShape2D.disabled = false
		
	visible = true
	set_process(true)
	set_physics_process(true)
	
	# 如果有生命周期计时，可以在这里启动
	# lifetime = 0.0


# 子弹自己判断要消失时调用
func despawn() -> void:
	visible = false
	set_process(false)
	set_physics_process(false)
	if has_node("CollisionShape2D"):
		$CollisionShape2D.disabled = true
	
	if pool:
		pool.release_bullet(self)
	else:
		queue_free()  # 安全后备
