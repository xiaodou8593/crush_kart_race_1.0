#ckr_utils:guis/marker_edit/route_point/_connect
# 从 A 连向 B。连接成功返回 1，重复连线或两次选中同一点返回 0
# 先以 A 为执行者调用 _get，再以 B 为执行者调用本函数

execute if score @s ckr_route_id = point_id int run return 0
scoreboard players operation temp_b int = @s ckr_route_id
execute as @e[tag=ckr_route_link] if score @s ckr_route_a = point_id int if score @s ckr_route_b = temp_b int run return 0
scoreboard players operation end_x int = @s x
scoreboard players operation end_y int = @s y
scoreboard players operation end_z int = @s z
return run execute at @s summon marker run function ckr_utils:guis/marker_edit/route_point/connect/set
