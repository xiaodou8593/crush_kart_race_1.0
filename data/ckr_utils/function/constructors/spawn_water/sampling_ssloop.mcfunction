#ckr_utils:constructors/spawn_water/sampling_ssloop
# ckr_utils:constructors/spawn_water/sampling调用

# 计算噪声值
scoreboard players operation stemp_div int = ssloop int
scoreboard players operation stemp_div int *= 1000000 int
execute store result storage math:io input float 0.000001 run scoreboard players operation stemp_div int /= inp int
execute store result score stemp_val int run compute default float math:sum_sines/_calc_value_25_norm 1000000

# 构造内层椭圆
scoreboard players operation a int = a_min int
scoreboard players operation b int = b_min int
# 计算内层椭圆距离
execute store result score stemp_min int run compute default float math:ellipse/_calc_dist
function math:ellipse/_to_uvec

# 构造外层椭圆
scoreboard players operation a int = a_max int
scoreboard players operation b int = b_max int
# 计算外层椭圆距离
execute store result score stemp_max int run compute default float math:ellipse/_calc_dist_uvec

# 基础偏移
scoreboard players add stemp_min int 20000
# 至少留出三格距离给沙滩
scoreboard players remove stemp_max int 30000
scoreboard players operation stemp_max int > stemp_min int
scoreboard players operation stemp_max int -= stemp_min int
execute store result score stemp_max int run compute default float ckr_utils:constructors/spawn_water/_sampling_scale
scoreboard players operation stemp_max int += stemp_min int

# 缩放uvec得到采样点
execute store result storage math:io input float 0.0001 run scoreboard players get stemp_max int
function math:uvec/_scale
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players operation uvec_x int += x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players operation uvec_y int += y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players operation uvec_z int += z int
data modify storage math:io points append from storage math:io xyz

scoreboard players add ssloop int 1
execute if score ssloop int < inp int run function ckr_utils:constructors/spawn_water/sampling_ssloop