#ckr_utils:air_init_check
# ckr_utils:air_init_main调用

execute store result storage math:io xyz[0] double 1 run scoreboard players get x int
execute store result storage math:io xyz[1] double 1 run scoreboard players get y int
execute store result storage math:io xyz[2] double 1 run scoreboard players get z int
data modify entity @s Pos set from storage math:io xyz
scoreboard players set res int 0
execute at @s if loaded ~ ~ ~ run scoreboard players add res int 1
execute at @s if loaded ~16 ~ ~ run scoreboard players add res int 1
execute at @s if loaded ~ ~ ~16 run scoreboard players add res int 1
execute at @s if loaded ~16 ~ ~16 run scoreboard players add res int 1

# 区块安全
tp @s 0 0 0

execute if score res int matches 4 run return 1
return 0