#ckr_utils:guis/marker_edit/render/group
# ckr_utils:guis/marker_edit/_render调用
# 每条线的 ckr_route_step 记录箭头组号，轮到该组时 temp_arrow 为 1

scoreboard players operation @s ckr_route_step = temp_group int
execute store success score temp_arrow int if score temp_group int = temp_phase int
scoreboard players add temp_group int 1
scoreboard players operation temp_group int %= 4 int
function ckr_utils:guis/marker_edit/render/segment
