#ckr_utils:guis/marker_edit/main/pick/step
# ckr_utils:guis/marker_edit/main/pick调用
# 从近到远检查 32 格内的路线点，命中第一个就停止
# 用大数圆规估算潜影贝中心在视线上的投影，用两个选择框检查投影是否在碰撞箱内

tp @s ~ ~ ~ ~ ~
execute \
as @e[tag=ckr_route_point,distance=..32,sort=nearest] positioned ^ ^ ^32 positioned as @s[distance=..32.3] \
positioned ~ ~ ~2048 facing entity @s eyes positioned ^ ^ ^1024 positioned ~ ~ ~-1024 \
rotated as 0-0-0-0-0 positioned ^ ^ ^1024 facing entity 0-0-0-0-0 feet positioned ^ ^ ^1024 \
facing entity @s feet rotated ~ 0 positioned ^ ^ ^0.26 \
positioned ~-0.01 ~-0.01 ~-0.01 as @s[dx=0,dy=0,dz=0] positioned ~-0.98 ~-0.98 ~-0.98 at @s[dx=0,dy=0,dz=0] \
run return run tag @s add ckr_route_pick
