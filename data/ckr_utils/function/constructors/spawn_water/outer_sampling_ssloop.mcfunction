#ckr_utils:constructors/spawn_water/outer_sampling_ssloop
# ckr_utils:constructors/spawn_water/outer_sampling调用

function math:ellipse/_to_uvec
# 计算外层椭圆距离
execute store result score stemp_max int run compute default float math:ellipse/_calc_dist
# 缩放uvec得到采样点
execute store result storage math:io input float 0.0001 run scoreboard players get stemp_max int
function math:uvec/_scale
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players operation uvec_x int += x int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players operation uvec_z int += z int
data modify storage math:io points append from storage math:io xyz

scoreboard players add ssloop int 1
execute if score ssloop int < inp int run function ckr_utils:constructors/spawn_water/outer_sampling_ssloop