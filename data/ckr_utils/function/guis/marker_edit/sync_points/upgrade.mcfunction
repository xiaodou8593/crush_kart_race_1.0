#ckr_utils:guis/marker_edit/sync_points/upgrade
# ckr_utils:guis/marker_edit/sync_points/check调用
# 旧版连线只存了端点编号。两个端点都能找到才补上坐标，否则删除这条连线

scoreboard players operation temp_a int = @s ckr_route_a
scoreboard players operation temp_b int = @s ckr_route_b
execute as @e[tag=ckr_route_point] if score @s ckr_route_id = temp_a int run tag @s add ckr_route_from
execute as @e[tag=ckr_route_point] if score @s ckr_route_id = temp_b int run tag @s add ckr_route_to
execute if entity @e[tag=ckr_route_from,limit=1] if entity @e[tag=ckr_route_to,limit=1] run function ckr_utils:guis/marker_edit/sync_points/move
tag @e[tag=ckr_route_from] remove ckr_route_from
tag @e[tag=ckr_route_to] remove ckr_route_to
execute unless entity @s[tag=ckr_route_segment] run kill @s
