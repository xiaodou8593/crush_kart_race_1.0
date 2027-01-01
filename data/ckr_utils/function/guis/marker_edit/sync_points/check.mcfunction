#ckr_utils:guis/marker_edit/sync_points/check
# ckr_utils:guis/marker_edit/sync_points调用
# 潜影贝吸附方块后可能偏离原坐标。在端点附近 2 格内按编号查找，缺少任一端就删除连线

execute unless entity @s[tag=ckr_route_segment] run return run function ckr_utils:guis/marker_edit/sync_points/upgrade
scoreboard players operation temp_a int = @s ckr_route_a
scoreboard players operation temp_b int = @s ckr_route_b
scoreboard players set temp_ends int 0
data modify entity 0-0-0-0-0 Pos set from entity @s data.start
execute positioned as 0-0-0-0-0 as @e[type=shulker,tag=ckr_route_point,distance=..2] if score @s ckr_route_id = temp_a int run scoreboard players add temp_ends int 1
data modify entity 0-0-0-0-0 Pos set from entity @s data.end
execute positioned as 0-0-0-0-0 as @e[type=shulker,tag=ckr_route_point,distance=..2] if score @s ckr_route_id = temp_b int run scoreboard players add temp_ends int 1
execute unless score temp_ends int matches 2 run kill @s
