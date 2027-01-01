#ckr_utils:guis/marker_edit/route_point/_set_start
# 将当前路线点设为赛道起点，染成黄色
# 以路线点为执行者

execute as @e[tag=ckr_route_start] run data merge entity @s {Color:3b}
tag @e[tag=ckr_route_start] remove ckr_route_start
tag @s add ckr_route_start
data merge entity @s {Color:4b}
