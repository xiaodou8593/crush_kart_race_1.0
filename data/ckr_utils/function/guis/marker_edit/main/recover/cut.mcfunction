#ckr_utils:guis/marker_edit/main/recover/cut
# ckr_utils:guis/marker_edit/main/recover/tail调用
# 只要还有一条线从 A 出发，A 就不能作为末端

scoreboard players operation temp_a int = @s ckr_route_a
data modify entity 0-0-0-0-0 Pos set from entity @s data.start
execute positioned as 0-0-0-0-0 as @e[tag=ckr_route_sink,distance=..2] if score @s ckr_route_id = temp_a int run tag @s remove ckr_route_sink
execute as 0-0-0-0-0 in minecraft:overworld run tp @s 0 0 0 0 0
