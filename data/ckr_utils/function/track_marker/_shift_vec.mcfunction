#ckr_utils:track_marker/_shift_vec
# 把线段的起点和终点平移相同的距离，保持里程不变
# 输入 math:vec{<vec_x,int,1w>,<vec_y,int,1w>,<vec_z,int,1w>} 为平移量

scoreboard players operation start_x int += vec_x int
scoreboard players operation start_y int += vec_y int
scoreboard players operation start_z int += vec_z int
scoreboard players operation end_x int += vec_x int
scoreboard players operation end_y int += vec_y int
scoreboard players operation end_z int += vec_z int
