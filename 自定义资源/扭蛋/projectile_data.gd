class_name GashaponData
extends Resource

enum Rarity{
	Common, #普通
	Rare, #稀有
	Epic, #史诗
	Unique #唯一
}

enum Tag{
	AttackLaunch,
	AttackField,
	Assist,
	
}

@export_group("基本信息")
@export var id:int 
@export var name: String
@export var rarity:Rarity
@export var tag:Tag
@export_multiline var introduction:String

@export_group("必要数据")
@export var visual:GashaponVisualData
@export var stats: GashaponStatsData
@export var collision_shape: Shape2D  # 碰撞场景
@export var projectile_scene: PackedScene  # 实体场景
