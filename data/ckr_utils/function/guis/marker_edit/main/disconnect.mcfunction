#ckr_utils:guis/marker_edit/main/disconnect
# ckr_utils:guis/marker_edit/main调用
# 先点 A 再点 B，只断开 A->B，保留反向的 B->A

scoreboard players set temp_tool int 3
execute unless function ckr_utils:guis/marker_edit/main/select_pair run return 0
execute as @e[tag=ckr_route_pick,limit=1] store result score temp_cut int run function ckr_utils:guis/marker_edit/route_point/_disconnect
execute if score temp_cut int matches 1 run return run tellraw @s "已断开连线"
tellraw @s "这个方向没有连线，请按箭头方向依次点选"
