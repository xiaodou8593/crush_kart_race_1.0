#ckr_utils:guis/marker_edit/route_point/_set_last
# 将当前点设为下一条自动连线的起点
# 执行者为路线点

tag @e[tag=ckr_route_last] remove ckr_route_last
tag @s add ckr_route_last
