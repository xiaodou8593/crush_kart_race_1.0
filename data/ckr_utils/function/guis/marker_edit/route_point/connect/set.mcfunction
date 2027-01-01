#ckr_utils:guis/marker_edit/route_point/connect/set
# ckr_utils:guis/marker_edit/route_point/_connect调用
# 连线存两端坐标，绘制时无需再查找潜影贝。实体放在中点，方便按距离筛选

tag @s add ckr_route_link
scoreboard players operation @s ckr_route_a = point_id int
scoreboard players operation @s ckr_route_b = temp_b int
scoreboard players operation @s start_x = start_x int
scoreboard players operation @s start_y = start_y int
scoreboard players operation @s start_z = start_z int
scoreboard players operation @s end_x = end_x int
scoreboard players operation @s end_y = end_y int
scoreboard players operation @s end_z = end_z int
function ckr_utils:track_marker/_set_segment
execute at @s run function ckr_utils:guis/marker_edit/_pin
return 1
