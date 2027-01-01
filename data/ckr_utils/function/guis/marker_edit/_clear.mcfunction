#ckr_utils:guis/marker_edit/_clear
# 切换赛道或退出主编辑器时，清掉这条路线的点、线和标记

function ckr_utils:guis/marker_edit/clear_points
execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] run function ckr_utils:track_marker/_del
scoreboard players reset #expected ckr_route_id

# 只取消编辑器自己加的强加载
execute as @e[tag=ckr_route_chunk] at @s run forceload remove ~ ~
kill @e[tag=ckr_route_chunk]
