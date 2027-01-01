#ckr_utils:guis/marker_edit/main/set_start
# ckr_utils:guis/marker_edit/main调用

execute unless entity @e[tag=ckr_route_pick,limit=1] run return run tellraw @s "请瞄准路线点"
execute as @e[tag=ckr_route_pick,limit=1] run function ckr_utils:guis/marker_edit/route_point/_set_start
tellraw @s "起点已改"
