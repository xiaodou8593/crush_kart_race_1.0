#ckr_utils:guis/marker_edit/restore/edge
# ckr_utils:guis/marker_edit/_restore调用
# 执行者为赛道标记。按原方向恢复 A->B
# prefix_dist 是到 A 的最短路程，为 0 时 A 就是赛道起点

scoreboard players operation x int = @s start_x
scoreboard players operation y int = @s start_y
scoreboard players operation z int = @s start_z
function ckr_utils:guis/marker_edit/restore/point
execute if score @s prefix_dist matches 0 as @e[tag=ckr_route_match,limit=1] run function ckr_utils:guis/marker_edit/route_point/_set_start
execute as @e[tag=ckr_route_match,limit=1] run function ckr_utils:guis/marker_edit/route_point/_get

scoreboard players operation x int = @s end_x
scoreboard players operation y int = @s end_y
scoreboard players operation z int = @s end_z
function ckr_utils:guis/marker_edit/restore/point
execute if score temp_invalid int matches 0 as @e[tag=ckr_route_match,limit=1] run function ckr_utils:guis/marker_edit/route_point/_connect
tag @e[tag=ckr_route_match] remove ckr_route_match
