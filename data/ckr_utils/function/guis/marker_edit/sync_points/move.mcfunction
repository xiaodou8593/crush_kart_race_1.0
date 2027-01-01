#ckr_utils:guis/marker_edit/sync_points/move
# ckr_utils:guis/marker_edit/sync_points/upgrade调用
# 把原来放在 0 8 0 的连线移到中点

scoreboard players operation @s start_x = @e[tag=ckr_route_from,limit=1] x
scoreboard players operation @s start_y = @e[tag=ckr_route_from,limit=1] y
scoreboard players operation @s start_z = @e[tag=ckr_route_from,limit=1] z
scoreboard players operation @s end_x = @e[tag=ckr_route_to,limit=1] x
scoreboard players operation @s end_y = @e[tag=ckr_route_to,limit=1] y
scoreboard players operation @s end_z = @e[tag=ckr_route_to,limit=1] z
function ckr_utils:track_marker/_set_segment
execute at @s run function ckr_utils:guis/marker_edit/_pin
