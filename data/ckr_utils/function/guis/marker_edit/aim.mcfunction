#ckr_utils:guis/marker_edit/aim
# ckr_utils:guis/marker_edit/main、_reset_selection调用
# ckr_route_pick 标记本刻瞄准的点，ckr_route_aim 标记上次高亮的点

# 用 tag 的执行结果同步发光状态，移出准星时写 0，移入时写 1
execute as @e[tag=ckr_route_aim,tag=!ckr_route_pick] store success entity @s Glowing byte 0 run tag @s remove ckr_route_aim
execute as @e[tag=ckr_route_pick,tag=!ckr_route_aim] store success entity @s Glowing byte 1 run tag @s add ckr_route_aim
