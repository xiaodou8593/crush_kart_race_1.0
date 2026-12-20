#ckr_utils:constructors/spawn_water/center_rec_stone
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 15

data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj
scoreboard players operation a int = a_min int
scoreboard players operation b int = b_min int

# 根据椭圆构造中心区域石头长方体
scoreboard players set ssloop int 45
scoreboard players set inp int 360
execute store result score stemp_x int store result score stemp_sx int run compute default float math:ellipse/_calc_sx
execute store result score stemp_z int store result score stemp_sz int run compute default float math:ellipse/_calc_sz
scoreboard players operation stemp_x int *= -1 int
scoreboard players operation stemp_z int *= -1 int
scoreboard players operation stemp_x int += x int
scoreboard players operation stemp_z int += z int
scoreboard players operation stemp_sx int *= 2 int
scoreboard players operation stemp_sz int *= 2 int

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get stemp_x int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get stemp_z int
execute store result storage ckr_utils:io sx double 0.0001 run scoreboard players get stemp_sx int
execute store result storage ckr_utils:io sz double 0.0001 run scoreboard players get stemp_sz int
# 迭代y坐标
scoreboard players operation loop int = fill_layer int
execute if score loop int <= h int as 0-0-0-0-0 run function ckr_utils:constructors/spawn_water/center_rec_stone_loop
scoreboard players operation fill_layer int = loop int

execute if score fill_layer int <= h int run return fail
# 下一刻跳转到dfs_1状态
scoreboard players set dfs_pause int 0
data modify storage ckr_utils:io dfs_pause_pos_list set value []
data modify storage vp_core:io constructor_state set value "dfs_1"