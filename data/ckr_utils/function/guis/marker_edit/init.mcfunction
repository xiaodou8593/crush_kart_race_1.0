#ckr_utils:guis/marker_edit/init
# ckr_utils:_init、ckr_utils:guis/marker_edit/main调用
# ckr_route_step 在玩家身上记录白线刷新倒计时，在线段上记录箭头分组

scoreboard objectives add ckr_route_id dummy
scoreboard objectives add ckr_route_a dummy
scoreboard objectives add ckr_route_b dummy
scoreboard objectives add ckr_route_step dummy
scoreboard objectives add ckr_route_tool dummy
data modify storage ckr_utils:io marker_edit_init set value 1b
