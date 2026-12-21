#ckr_utils:constructors/spawn_water/blossom/petals
# ckr_utils:constructors/spawn_water/blossom/meadow调用
# ckr_utils:constructors/spawn_water/blossom/tree调用

execute unless block ~ ~ ~ minecraft:grass_block run return fail
execute if score stemp_band int matches 0 run setblock ~ ~1 ~ minecraft:pink_petals[flower_amount=4] keep
execute if score stemp_band int matches 1 run setblock ~ ~1 ~ minecraft:wildflowers[flower_amount=4] keep
execute if block ~1 ~ ~ minecraft:grass_block run setblock ~1 ~1 ~ minecraft:pink_petals[flower_amount=3,facing=west] keep
execute if block ~ ~ ~1 minecraft:grass_block run setblock ~ ~1 ~1 minecraft:pink_petals[flower_amount=2,facing=south] keep
execute if block ~-1 ~ ~ minecraft:grass_block run setblock ~-1 ~1 ~ minecraft:pink_petals[facing=east] keep
execute if block ~ ~ ~-1 minecraft:grass_block run setblock ~ ~1 ~-1 minecraft:white_tulip keep
execute if block ~1 ~ ~1 minecraft:grass_block run setblock ~1 ~1 ~1 minecraft:pink_tulip keep