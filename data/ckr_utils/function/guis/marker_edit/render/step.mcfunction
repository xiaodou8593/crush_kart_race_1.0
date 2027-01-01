#ckr_utils:guis/marker_edit/render/step
# ckr_utils:guis/marker_edit/render/draw调用
# @s 留在终点，执行位置沿线每次前进 1 格。每段最多画 48 个白点

particle minecraft:end_rod ~ ~0.58 ~ 0 0 0 0 1 force @a[tag=ckr_route_view]
scoreboard players add loop int 1
execute if score loop int matches 48.. run return 0
execute unless entity @s[distance=..1] positioned ^ ^ ^1 run function ckr_utils:guis/marker_edit/render/step
