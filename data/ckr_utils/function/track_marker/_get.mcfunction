#ckr_utils:track_marker/_get
# 从标记读取两端坐标、有效半径和本段前后的最短路程
# 执行者为 track_marker 实例，读出的数值存在 int 记分板上，1 格记作 10000

scoreboard players operation start_x int = @s start_x
scoreboard players operation start_y int = @s start_y
scoreboard players operation start_z int = @s start_z
scoreboard players operation end_x int = @s end_x
scoreboard players operation end_y int = @s end_y
scoreboard players operation end_z int = @s end_z
scoreboard players operation radius int = @s radius
scoreboard players operation prefix_dist int = @s prefix_dist
scoreboard players operation suffix_dist int = @s suffix_dist
