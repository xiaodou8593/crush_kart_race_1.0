#ckr_utils:guis/marker_edit/_restore
# 把赛道标记还原为可编辑的潜影贝和连线
# 执行者为编辑玩家。多段线共用同一个端点时，只生成一只潜影贝
# 解构成功返回 1，失败时保留原路线

execute unless function ckr_utils:guis/marker_edit/_can_save run return fail
execute unless entity @e[tag=ckr_utils_track_marker,tag=!vp_instance,limit=1] run tellraw @s "没有已构建的路线"
execute unless entity @e[tag=ckr_utils_track_marker,tag=!vp_instance,limit=1] run return fail

function ckr_utils:guis/marker_edit/clear_points
scoreboard players set temp_invalid int 0
execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] at @s run function ckr_utils:guis/marker_edit/restore/edge
execute unless entity @e[tag=ckr_route_start,limit=1] run scoreboard players set temp_invalid int 1
execute if score temp_invalid int matches 1 run function ckr_utils:guis/marker_edit/clear_points
execute if score temp_invalid int matches 1 run tellraw @s "无法解构路线，原路线已保留"
execute if score temp_invalid int matches 1 run return fail

# 解构路线后从起点继续放点
execute as @e[tag=ckr_route_start,limit=1] run function ckr_utils:guis/marker_edit/route_point/_set_last
execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] run function ckr_utils:track_marker/_del
scoreboard players reset #expected ckr_route_id
tellraw @s "已解构路线"
return 1
