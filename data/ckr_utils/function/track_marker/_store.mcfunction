#ckr_utils:track_marker/_store
# 用记分板里的端点、半径和里程更新标记，重新计算中点和前进方向
# 执行者为 track_marker 实例。成功返回 1，检查失败时保留原数据并返回失败

execute unless function ckr_utils:track_marker/_check run return fail

scoreboard players operation @s start_x = start_x int
scoreboard players operation @s start_y = start_y int
scoreboard players operation @s start_z = start_z int
scoreboard players operation @s end_x = end_x int
scoreboard players operation @s end_y = end_y int
scoreboard players operation @s end_z = end_z int
scoreboard players operation @s radius = radius int
scoreboard players operation @s prefix_dist = prefix_dist int
scoreboard players operation @s suffix_dist = suffix_dist int

function ckr_utils:track_marker/set_operation
return 1
