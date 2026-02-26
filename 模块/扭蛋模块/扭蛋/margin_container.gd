extends MarginContainer

const TOOL_TIP_BOX_FLAT = preload("uid://db4ilfjqyvx2y")

var gashapon_data:GashaponData

func _make_custom_tooltip(_for_text: String) -> Object:
	var tool_tip:ToolTip = GameData.TOOL_TIP.instantiate()
	tool_tip.set_tool_tip(gashapon_data)
	#theme.set_stylebox("panel", "TooltipPanel", TOOL_TIP_BOX_FLAT)
	return tool_tip
