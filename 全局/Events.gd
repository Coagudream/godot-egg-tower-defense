extends Node
#region 扭蛋

signal gashapon_grag_start(gashapon:Gashapon)
signal gashapon_grag_end(gashapon:Gashapon)
#endregion

#region UI

signal request_open_wood_ui
signal request_close_wood_ui
#endregion

#region 金钱UI

signal add_coin(count:int)
signal sub_coin(count:int)
signal sub_coin_success(count:int)
signal sub_coin_fail(count:int)
#endregion
