#ckr_utils:constructors/spawn_water/beach_dfs
# ckr_utils:constructors/spawn_water/beach_dfs_start调用

scoreboard players set res int 0
execute if block ~ ~ ~ air run scoreboard players set res int 1
execute if score res int matches 0 run return fail

setblock ~ ~-1 ~ minecraft:stone
setblock ~ ~ ~ minecraft:sand

execute positioned ~1 ~ ~ run function ckr_utils:constructors/spawn_water/beach_dfs
execute positioned ~-1 ~ ~ run function ckr_utils:constructors/spawn_water/beach_dfs
execute positioned ~ ~ ~1 run function ckr_utils:constructors/spawn_water/beach_dfs
execute positioned ~ ~ ~-1 run function ckr_utils:constructors/spawn_water/beach_dfs