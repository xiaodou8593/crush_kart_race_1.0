#ckr_utils:constructors/spawn_water/sampling_loop
# ckr_utils:constructors/spawn_water/sampling调用

# 列表添加元素
data modify storage math:io sine_waves append value 0f
data modify storage math:io sine_waves append value 0f
data modify storage math:io sine_waves append value 0f

# 随机正弦波
# 计算振幅
data modify storage math:io sine_waves[-3] set compute default float ckr_utils:constructors/spawn_water/_amp

# 计算角频率
execute store result storage math:io sine_waves[-2] float 6.283185307 run scoreboard players get loop int

# 随机初始相位
execute store result storage math:io sine_waves[-1] float 0.000001 run random value 0..6283184 ckr_utils:gen_rand

scoreboard players add loop int 1
execute if score loop int matches ..25 run function ckr_utils:constructors/spawn_water/sampling_loop