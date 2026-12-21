#ckr_utils:constructors/spawn_water/blossom/trail
# ckr_utils:constructors/spawn_water/blossom/deep调用

execute positioned ^ ^ ^13 if block ~ ~ ~ minecraft:stone if block ~ ~1 ~ minecraft:water run setblock ~ ~ ~ minecraft:sea_lantern
execute positioned ^ ^ ^18 if block ~ ~ ~ minecraft:stone if block ~ ~1 ~ minecraft:water run setblock ~ ~ ~ minecraft:sea_lantern
execute positioned ^ ^ ^23 if block ~ ~ ~ minecraft:stone if block ~ ~1 ~ minecraft:water run setblock ~ ~ ~ minecraft:pearlescent_froglight
execute positioned ^ ^ ^32 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:stone if block ~ ~1 ~ minecraft:water run function ckr_utils:constructors/spawn_water/blossom/flower