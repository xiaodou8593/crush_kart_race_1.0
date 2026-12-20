#ckr_utils:constructors/spawn_water/beach_dfs_start
# ckr_utils:constructors/spawn_water/beach调用

# dfs最大限制
scoreboard players set stemp_dfs_limit int 500
scoreboard players set sloop int 0

data modify entity @s Pos set from storage math:io xyz
execute at @s run function ckr_utils:constructors/spawn_water/beach_dfs

# 区块安全
tp @s 0 0 0