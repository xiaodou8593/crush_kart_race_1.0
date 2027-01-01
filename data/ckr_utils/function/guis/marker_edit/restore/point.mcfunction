#ckr_utils:guis/marker_edit/restore/point
# ckr_utils:guis/marker_edit/restore/edge调用
# 按保存的三维坐标复用端点，避免在分叉处重复生成潜影贝。ckr_route_match 标记本次匹配或新建的点

tag @e[tag=ckr_route_match] remove ckr_route_match
execute as @e[type=shulker,tag=ckr_route_point,distance=..26] if score @s x = x int if score @s y = y int if score @s z = z int run tag @s add ckr_route_match
execute if entity @e[tag=ckr_route_match,limit=1] run return 1

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get z int
execute summon shulker run function ckr_utils:guis/marker_edit/restore/spawn
execute unless entity @e[tag=ckr_route_match,limit=1] run scoreboard players set temp_invalid int 1
