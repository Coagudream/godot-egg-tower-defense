extends Node

#region 扭蛋机
signal add_gashapon(gashapon_data: GashaponData)
#endregion


#region 扭蛋
signal gashapon_grag_start(gashapon:Gashapon)
signal gashapon_grag_end(gashapon:Gashapon)
#endregion

#region 门UI
signal request_open_wood_ui
signal request_close_wood_ui
#endregion

#region 血量UI
signal add_health(value:float)
signal sub_health(value:float)
signal add_max_health(value:float)
signal sub_max_health(value:float)
#endregion

#region 金钱UI
signal add_coin(count:int)
signal sub_coin(count:int)
signal sub_coin_spend_bool(is_success:bool)
#endregion


#region 进度UI
signal v_slider_add_value(count:float)  ##0->100
signal v_slider_max_value()
#endregion
