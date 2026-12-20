#ckr_utils:constructors/spawn_water/dfs_pause
# ckr_utils:constructors/spawn_water/dfs调用
# ckr_utils:constructors/spawn_water/beach_dfs调用

scoreboard players set dfs_pause int 1
tp @s ~ ~ ~
data modify storage ckr_utils:io dfs_pause_pos_list append from entity @s Pos