#ckr_utils:strip_area/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_utils:io input

execute store result score x int run data get storage ckr_utils:io input.coord[0] 10000
execute store result score y int run data get storage ckr_utils:io input.coord[1] 10000
execute store result score z int run data get storage ckr_utils:io input.coord[2] 10000
execute store result score chunk_x_min int run data get storage ckr_utils:io input.chunk_range[0]
execute store result score chunk_z_min int run data get storage ckr_utils:io input.chunk_range[1]
execute store result score chunk_x_max int run data get storage ckr_utils:io input.chunk_range[2]
execute store result score chunk_z_max int run data get storage ckr_utils:io input.chunk_range[3]
execute store result score d int run data get storage ckr_utils:io input.size[0] 10000
execute store result score h int run data get storage ckr_utils:io input.size[1] 10000
execute store result score l int run data get storage ckr_utils:io input.size[2] 10000
data modify storage ckr_utils:io run_func set from storage ckr_utils:io input.run_func
execute store result score index int run data get storage ckr_utils:io input.index
execute store result score respawn_x int run data get storage ckr_utils:io input.respawn_pos[0] 10000
execute store result score respawn_y int run data get storage ckr_utils:io input.respawn_pos[1] 10000
execute store result score respawn_z int run data get storage ckr_utils:io input.respawn_pos[2] 10000
execute store result score respawn_theta int run data get storage ckr_utils:io input.respawn_theta 10000