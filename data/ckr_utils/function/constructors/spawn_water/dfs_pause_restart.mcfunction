#ckr_utils:constructors/spawn_water/dfs_pause_restart
# ckr_utils:constructors/spawn_water/dfs_1调用
# ckr_utils:constructors/spawn_water/dfs_2调用
# ckr_utils:constructors/spawn_water/dfs_3调用
# ckr_utils:constructors/spawn_water/dfs_4调用
# ckr_utils:constructors/spawn_water/beach调用

execute if data storage ckr_utils:io dfs_pause_pos_list[0] run function ckr_utils:constructors/spawn_water/dfs_pause_restart_loop
execute unless data storage ckr_utils:io dfs_pause_pos_list[0] run scoreboard players set dfs_pause int 0

# 区块安全
tp @s 0 0 0