#ckr_utils:guis/marker_edit/main/connect
# ckr_utils:guis/marker_edit/main调用

scoreboard players set temp_tool int 1
execute unless function ckr_utils:guis/marker_edit/main/select_pair run return 0
execute as @e[tag=ckr_route_pick,limit=1] store result score temp_linked int run function ckr_utils:guis/marker_edit/route_point/_connect
execute if score temp_linked int matches 1 run return run tellraw @s "已按点选顺序连线"
tellraw @s "这个方向已经连过了"
