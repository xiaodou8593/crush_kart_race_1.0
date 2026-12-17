#ckr_utils:constructors/spawn_water/dfs_start
# ckr_utils:constructors/spawn_water/dfs_1调用
# ckr_utils:constructors/spawn_water/dfs_2调用
# ckr_utils:constructors/spawn_water/dfs_3调用
# ckr_utils:constructors/spawn_water/dfs_4调用

# 设置fill高度
scoreboard players operation stemp_h int = h int
execute store result storage ckr_utils:io temp_h int 1 run scoreboard players operation stemp_h int /= 10000 int

data modify entity @s Pos set from storage math:io xyz
execute at @s run function ckr_utils:constructors/spawn_water/dfs