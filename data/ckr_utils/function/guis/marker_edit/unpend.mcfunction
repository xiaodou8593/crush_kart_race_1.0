#ckr_utils:guis/marker_edit/unpend
# ckr_utils:guis/marker_edit/main、main/select_pair、main/select_pair/second、place、_reset_selection调用
# 取消选择时恢复原色。准星还指着这个点时，保留发光效果

execute as @e[tag=ckr_route_pend,tag=ckr_route_start] run data merge entity @s {Color:4b}
execute as @e[tag=ckr_route_pend,tag=!ckr_route_start] run data merge entity @s {Color:3b}
tag @e[tag=ckr_route_pend] remove ckr_route_pend
scoreboard players reset @s ckr_route_tool
scoreboard players reset @s ckr_route_a
