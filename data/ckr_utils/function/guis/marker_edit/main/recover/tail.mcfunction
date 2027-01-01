#ckr_utils:guis/marker_edit/main/recover/tail
# ckr_utils:guis/marker_edit/main/recover调用
# 没有连向其他点的路线点就是末端。多个末端中优先选离玩家最近的一个
# 找不到末端时，就从赛道起点继续连

tag @e[tag=ckr_route_sink] remove ckr_route_sink
tag @e[tag=ckr_route_point] add ckr_route_sink
execute as @e[tag=ckr_route_link] run function ckr_utils:guis/marker_edit/main/recover/cut
execute as @e[tag=ckr_route_sink,sort=nearest,limit=1] run function ckr_utils:guis/marker_edit/route_point/_set_last
execute unless entity @e[tag=ckr_route_last,limit=1] as @e[tag=ckr_route_start,limit=1] run function ckr_utils:guis/marker_edit/route_point/_set_last
tag @e[tag=ckr_route_sink] remove ckr_route_sink
