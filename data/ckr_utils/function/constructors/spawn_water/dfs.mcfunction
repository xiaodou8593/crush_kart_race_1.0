#ckr_utils:constructors/spawn_water/dfs
# ckr_utils:constructors/spawn_water/dfs_start调用

execute unless loaded ~ ~ ~ run return fail
execute unless block ~ ~ ~ minecraft:air run return fail
execute if score sloop int >= stemp_dfs_limit int run return run function ckr_utils:constructors/spawn_water/dfs_pause
scoreboard players add sloop int 1
execute store success score res int run setblock ~ ~ ~ minecraft:stone
execute unless score res int matches 1 run return fail

execute if score stemp_h int matches 1.. run function ckr_utils:constructors/spawn_water/dfs_macro with storage ckr_utils:io {}

execute positioned ~1 ~ ~ run function ckr_utils:constructors/spawn_water/dfs
execute positioned ~-1 ~ ~ run function ckr_utils:constructors/spawn_water/dfs
execute positioned ~ ~ ~1 run function ckr_utils:constructors/spawn_water/dfs
execute positioned ~ ~ ~-1 run function ckr_utils:constructors/spawn_water/dfs