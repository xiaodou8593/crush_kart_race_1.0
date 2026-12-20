#ckr_utils:constructors/spawn_water/beach
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 60

data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj
# 构造外层椭圆
scoreboard players operation a int = a_max int
scoreboard players operation b int = b_max int

scoreboard players set ssloop int 0
scoreboard players set inp int 360
function math:ellipse/_to_uvec
# 计算外层椭圆距离
execute store result score stemp_max int run compute default float math:ellipse/_calc_dist
# 缩放uvec得到采样点
execute store result storage math:io input float 0.0001 run scoreboard players get stemp_max int
function math:uvec/_scale
scoreboard players remove uvec_z int 20000
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players operation uvec_x int += x int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players operation uvec_z int += z int

# 设置最上层高度
scoreboard players operation stemp_h int = h int
scoreboard players operation stemp_h int /= 10000 int
scoreboard players operation stemp_h int *= 10000 int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players operation stemp_h int += y int

# 寻找一个未访问的暂停点
execute if score dfs_pause int matches 1 as 0-0-0-0-0 run function ckr_utils:constructors/spawn_water/dfs_pause_restart
execute as 0-0-0-0-0 run function ckr_utils:constructors/spawn_water/beach_dfs_start

execute if score dfs_pause int matches 1 run return fail
# 下一刻跳转到outer_polyline_air状态
data modify storage vp_core:io constructor_state set value "outer_polyline_air"