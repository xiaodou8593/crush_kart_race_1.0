#ckr_utils:constructors/spawn_water/beach_dfs
# ckr_utils:constructors/spawn_water/beach_dfs_start调用

execute unless loaded ~ ~ ~ run return fail
execute unless block ~ ~ ~ minecraft:air run return fail
execute if score sloop int >= stemp_dfs_limit int run return run function ckr_utils:constructors/spawn_water/dfs_pause
scoreboard players add sloop int 1
setblock ~ ~-1 ~ minecraft:stone
execute store success score res int run setblock ~ ~ ~ minecraft:sand
execute unless score res int matches 1 run return fail

execute positioned ~1 ~ ~ run function ckr_utils:constructors/spawn_water/beach_dfs
execute positioned ~-1 ~ ~ run function ckr_utils:constructors/spawn_water/beach_dfs
execute positioned ~ ~ ~1 run function ckr_utils:constructors/spawn_water/beach_dfs
execute positioned ~ ~ ~-1 run function ckr_utils:constructors/spawn_water/beach_dfs