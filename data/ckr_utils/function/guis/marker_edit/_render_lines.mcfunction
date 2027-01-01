#ckr_utils:guis/marker_edit/_render_lines
# 在赛道主界面画已构建的路线，只显示白线
# 执行者为编辑玩家

scoreboard players set @s ckr_route_step 12
execute unless score #expected ckr_route_id matches 1.. run return 0
scoreboard players set temp_lines int 1
scoreboard players set temp_arrow int 0
tag @s add ckr_route_view
execute as @e[type=marker,tag=ckr_utils_track_marker,tag=!vp_instance] run function ckr_utils:guis/marker_edit/render/segment
execute as 0-0-0-0-0 in minecraft:overworld run tp @s 0 0 0 0 0
tag @s remove ckr_route_view
