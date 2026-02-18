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
	Assist,
}

enum AttackMethods{
	Launch,
	Orbit,
}

@export_group("基本信息")
@export var id:int
@export var name: String
@export var rarity:Rarity
@export var type:Type
@export var icon:Texture2D
@export var attack_methods:AttackMethods
@export_multiline var introduction:String
@export var damage: int = 10

@export_group("Launch")
@export var effect_interval_time:float
@export var direction:Vector2
@export var penetrate:int
@export var speed: float

@export_group("Orbit")

var node:Node2D

func apply_effect() -> void:
	pass
