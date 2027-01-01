#ckr_utils:guis/marker_edit/_can_save
# 检查当前路线能否保存或解构
# 执行者为编辑玩家。场上还有草稿或已加载的段数与记录不符时返回失败，否则返回 1

execute if entity @e[tag=ckr_route_new,limit=1] run tellraw @s "还有刚放下的路线点，请先构建路线"
execute if entity @e[tag=ckr_route_new,limit=1] run return fail
execute if entity @e[tag=ckr_route_point,limit=1] run tellraw @s "还有路线点没构建"
execute if entity @e[tag=ckr_route_point,limit=1] run return fail

execute store result score temp_found int if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance]
execute if score #expected ckr_route_id matches 1.. unless score temp_found int = #expected ckr_route_id run tellraw @s "路线没有全部加载"
execute if score #expected ckr_route_id matches 1.. unless score temp_found int = #expected ckr_route_id run return fail
return 1
