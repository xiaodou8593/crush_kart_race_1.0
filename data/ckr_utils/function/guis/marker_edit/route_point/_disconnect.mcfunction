#ckr_utils:guis/marker_edit/route_point/_disconnect
# 只断开 A->B，保留 B->A 和其他分支。成功返回 1，找不到连线返回 0
# 先以 A 为执行者调用 _get，再以 B 为执行者调用本函数

scoreboard players operation temp_b int = @s ckr_route_id
execute as @e[tag=ckr_route_link] if score @s ckr_route_a = point_id int if score @s ckr_route_b = temp_b int run return run kill @s
return 0
