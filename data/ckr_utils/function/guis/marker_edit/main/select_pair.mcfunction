#ckr_utils:guis/marker_edit/main/select_pair
# ckr_utils:guis/marker_edit/main/connect、main/disconnect调用
# 执行者为玩家。temp_tool 为 1 时连线，为 3 时断线
# 选中两个不同的点才返回 1。此时 _get 已读出第一个点 A，ckr_route_pick 标记第二个点 B

execute unless entity @e[tag=ckr_route_pick,limit=1] run tellraw @s "请瞄准路线点"
execute unless entity @e[tag=ckr_route_pick,limit=1] run return 0
scoreboard players operation temp_b int = @e[tag=ckr_route_pick,limit=1] ckr_route_id
execute if score @s ckr_route_tool = temp_tool int if score @s ckr_route_a = @e[tag=ckr_route_pend,limit=1] ckr_route_id run return run function ckr_utils:guis/marker_edit/main/select_pair/second

function ckr_utils:guis/marker_edit/unpend
scoreboard players operation @s ckr_route_tool = temp_tool int
scoreboard players operation @s ckr_route_a = temp_b int
tag @e[tag=ckr_route_pick,limit=1] add ckr_route_pend
data merge entity @e[tag=ckr_route_pend,limit=1] {Color:13b}
execute if score temp_tool int matches 1 run tellraw @s "请点要连到的终点，再点绿色起点可取消"
execute if score temp_tool int matches 3 run tellraw @s "请点要断开的终点，再点绿色起点可取消"
return 0
