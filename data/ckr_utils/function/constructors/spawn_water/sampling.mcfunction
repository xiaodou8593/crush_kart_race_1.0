#ckr_utils:constructors/spawn_water/sampling
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 5
# 下一刻跳转到polyline状态
data modify storage vp_core:io constructor_state set value "polyline"

data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj

data modify storage math:io sine_waves set value []
function math:primes/_reset
scoreboard players set loop int 1
scoreboard players set temp_exp int 150
execute if score loop int matches ..25 run function ckr_utils:constructors/spawn_water/sampling_loop

# 计算归一化参数
scoreboard players set stemp_min int 2147483647
scoreboard players set stemp_max int -2147483648
scoreboard players set inp int 150
scoreboard players set sloop int 0
execute if score sloop int < inp int run function ckr_utils:constructors/spawn_water/sampling_sloop
execute store result storage math:io input_delta float 0.000001 run scoreboard players operation stemp_max int -= stemp_min int
execute store result storage math:io input_base float -0.000001 run scoreboard players get stemp_min int

data modify storage math:io points set value []
# 获取所有采样点
scoreboard players set inp int 150
scoreboard players set ssloop int 0
execute if score ssloop int < inp int run function ckr_utils:constructors/spawn_water/sampling_ssloop

# 采样点首位相接
data modify storage math:io points append from storage math:io points[0]