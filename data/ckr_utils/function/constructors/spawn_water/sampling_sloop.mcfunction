#ckr_utils:constructors/spawn_water/sampling_sloop
# ckr_utils:constructors/spawn_water/sampling调用

scoreboard players operation stemp_div int = sloop int
scoreboard players operation stemp_div int *= 1000000 int
execute store result storage math:io input float 0.000001 run scoreboard players operation stemp_div int /= inp int
execute store result score stemp_val int run compute default float math:sum_sines/_calc_value_25 1000000
scoreboard players operation stemp_min int < stemp_val int
scoreboard players operation stemp_max int > stemp_val int

scoreboard players add sloop int 1
execute if score sloop int < inp int run function ckr_utils:constructors/spawn_water/sampling_sloop