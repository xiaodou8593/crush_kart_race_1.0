#ckr_utils:constructors/spawn_water/dfs
# ckr_utils:constructors/spawn_water/dfs_start调用

execute if block ~ ~ ~ minecraft:stone run return fail
execute if block ~ ~ ~ minecraft:structure_void run return fail

setblock ~ ~ ~ stone
execute if score stemp_h int matches 1.. run function ckr_utils:constructors/spawn_water/dfs_macro with storage ckr_utils:io {}

execute positioned ~1 ~ ~ run function ckr_utils:constructors/spawn_water/dfs
execute positioned ~-1 ~ ~ run function ckr_utils:constructors/spawn_water/dfs
execute positioned ~ ~ ~1 run function ckr_utils:constructors/spawn_water/dfs
execute positioned ~ ~ ~-1 run function ckr_utils:constructors/spawn_water/dfs