#ckr_utils:constructors/spawn_water/dfs_3
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 30

data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj
scoreboard players operation a int = a_min int
scoreboard players operation b int = b_min int

# 根据椭圆寻找dfs起点
scoreboard players set ssloop int 180
scoreboard players set inp int 360
execute store result score stemp_sx int run compute default float math:ellipse/_calc_sx
execute store result score stemp_sz int run compute default float math:ellipse/_calc_sz
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players operation stemp_sx int += x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players operation stemp_sz int += z int
# 寻找一个未访问的暂停点
execute if score dfs_pause int matches 1 as 0-0-0-0-0 run function ckr_utils:constructors/spawn_water/dfs_pause_restart
execute as 0-0-0-0-0 run function ckr_utils:constructors/spawn_water/dfs_start

execute if score dfs_pause int matches 1 run return fail
# 下一刻跳转到dfs_4状态
scoreboard players set dfs_pause int 0
data modify storage ckr_utils:io dfs_pause_pos_list set value []
data modify storage vp_core:io constructor_state set value "dfs_4"