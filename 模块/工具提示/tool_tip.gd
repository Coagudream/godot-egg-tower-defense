class_name ToolTip
extends PanelContainer

var icon: TextureRect
var gname: Label
var raity: Label
var damage: Label
var speed: Label
var time: Label
var pierce: Label
var tag: Label
var rich_text: RichTextLabel



func set_tool_tip(gashapon_data:GashaponData) -> void:
	icon = %Icon
	gname = %Gname
	raity = %Raity
	damage = %Damage
	speed = %Speed
	time = %Time
	pierce = %Pierce
	tag = %Tag
	rich_text = %RichText
	
	icon.texture = gashapon_data.visual.icon
	gname.text = "%s" %gashapon_data.name
	damage.text = "触碰伤害%s" %gashapon_data.stats.damage
	speed.text = "飞行速度%s" %int(gashapon_data.stats.speed)
	time.text = "间隔时间%s" %gashapon_data.stats.interval_time
	pierce.text = "穿透次数%s" %gashapon_data.stats.pierce_count
	rich_text.text =  gashapon_data.introduction
	
	match gashapon_data.tag:
		GashaponData.Tag.AttackLaunch:tag.text = "发射"
		GashaponData.Tag.AttackField: tag.text = "区域"
		GashaponData.Tag.Assist:      tag.text = "辅助"
			
	match gashapon_data.rarity:
		GashaponData.Rarity.Common: raity.text = "普通"
		GashaponData.Rarity.Rare:   raity.text = "稀有"
		GashaponData.Rarity.Epic:   raity.text = "史诗"
		GashaponData.Rarity.Unique: raity.text = "传说"
