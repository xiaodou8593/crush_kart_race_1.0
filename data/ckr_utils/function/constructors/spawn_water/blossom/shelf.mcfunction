#ckr_utils:constructors/spawn_water/blossom/shelf
# ckr_utils:constructors/spawn_water/blossom/wall调用

fill ~-1 ~-9 ~-1 ~1 ~-8 ~1 minecraft:tuff replace minecraft:water
fill ~-2 ~-7 ~-2 ~2 ~-6 ~2 minecraft:mossy_cobblestone replace minecraft:water
execute if score stemp_arc int matches 0..8 run fill ~-2 ~-5 ~-2 ~2 ~-5 ~2 minecraft:sandstone replace minecraft:water
execute if score stemp_arc int matches 19..22 run fill ~-2 ~-5 ~-2 ~2 ~-5 ~2 minecraft:prismarine replace minecraft:water
execute positioned ^ ^-4 ^1.5 if block ~ ~ ~ minecraft:water if block ~ ~-1 ~ minecraft:sandstone run setblock ~ ~ ~ minecraft:seagrass
execute positioned ^ ^-4 ^1.5 if block ~ ~ ~ minecraft:water if block ~ ~-1 ~ minecraft:prismarine run setblock ~ ~ ~ minecraft:sea_pickle[pickles=3,waterlogged=true]