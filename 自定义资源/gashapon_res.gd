class_name GashaponRes
extends Resource

enum Rarity{
	Common, #普通
	Rare, #稀有
	Epic, #史诗
	Unique #唯一
}

enum Type{
	Attack,
	Support
}

@export var id:int
@export var rarity:Rarity
@export var type:Type
@export var effect_interval_time:float
@export var direction:Vector2
@export var icon:Texture2D
@export_multiline var introduction:String

var node:Node2D

func apply_effect() -> void:
	pass
