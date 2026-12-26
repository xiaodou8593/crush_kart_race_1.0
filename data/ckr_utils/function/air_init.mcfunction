#ckr_utils:air_init
# ckr_utils:_init调用

execute store result storage math:io xyz[0] double 1 run scoreboard players get x int
execute store result storage math:io xyz[1] double 1 run scoreboard players get y int
execute store result storage math:io xyz[2] double 1 run scoreboard players get z int
data modify entity @s Pos set from storage math:io xyz
execute at @s run forceload add ~ ~ ~31 ~31

# 区块安全
tp @s 0 0 0

schedule function ckr_utils:air_init_main 1t replace