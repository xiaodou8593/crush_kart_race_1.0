#ckr_utils:constructors/spawn_water/dfs_pause_restart_loop
# ckr_utils:constructors/spawn_water/dfs_pause_restart调用

data modify entity @s Pos set from storage ckr_utils:io dfs_pause_pos_list[0]
data remove storage ckr_utils:io dfs_pause_pos_list[0]
scoreboard players set res int 1
execute at @s unless loaded ~ ~ ~ run scoreboard players set res int 0
execute at @s unless block ~ ~ ~ minecraft:air run scoreboard players set res int 0
execute if score res int matches 1 run return run data modify storage math:io xyz set from entity @s Pos

execute if data storage ckr_utils:io dfs_pause_pos_list[0] run function ckr_utils:constructors/spawn_water/dfs_pause_restart_loop