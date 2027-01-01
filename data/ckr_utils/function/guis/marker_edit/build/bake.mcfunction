#ckr_utils:guis/marker_edit/build/bake
# ckr_utils:guis/marker_edit/_build调用
# 执行者为连线 A->B。去程取 A 的 prefix_dist，回程取 B 的 suffix_dist
# 经过这段的最短一圈 = 起点到 A 的最短路程 + A 到 B 的段长 + B 回起点的最短路程

function ckr_utils:guis/marker_edit/build/find_points

scoreboard players operation start_x int = @s start_x
scoreboard players operation start_y int = @s start_y
scoreboard players operation start_z int = @s start_z
scoreboard players operation end_x int = @s end_x
scoreboard players operation end_y int = @s end_y
scoreboard players operation end_z int = @s end_z
scoreboard players operation prefix_dist int = @e[tag=ckr_route_from,limit=1] prefix_dist
scoreboard players operation suffix_dist int = @e[tag=ckr_route_to,limit=1] suffix_dist
tag @e[tag=ckr_route_from] remove ckr_route_from
tag @e[tag=ckr_route_to] remove ckr_route_to
scoreboard players set radius int 200000

function ckr_utils:track_marker/_model
data modify storage ckr_utils:io input set from storage ckr_utils:io result
execute store success score temp_baked int run function ckr_utils:track_marker/_new
execute unless score temp_baked int matches 1 run scoreboard players set temp_invalid int 1
execute if score temp_baked int matches 1 as @e[tag=result,limit=1] at @s run function ckr_utils:guis/marker_edit/_pin
