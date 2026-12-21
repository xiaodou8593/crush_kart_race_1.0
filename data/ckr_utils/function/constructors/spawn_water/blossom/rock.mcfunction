#ckr_utils:constructors/spawn_water/blossom/rock
# ckr_utils:constructors/spawn_water/blossom/rim调用

execute unless block ~ ~1 ~ minecraft:air run return fail
fill ~-2 ~ ~-1 ~2 ~ ~1 minecraft:gravel replace minecraft:sand
execute unless block ~-1 ~ ~ minecraft:gravel run return fail
execute unless block ~1 ~ ~ minecraft:gravel run return fail
execute unless block ~ ~ ~1 minecraft:gravel run return fail
execute unless block ~ ~ ~-1 minecraft:gravel run return fail

# 石座
fill ~-1 ~1 ~ ~1 ~1 ~ minecraft:andesite replace minecraft:air
fill ~ ~1 ~-1 ~ ~1 ~1 minecraft:mossy_cobblestone replace minecraft:air

# 苔顶与杜鹃
execute if score stemp_band int matches 0 run setblock ~ ~2 ~ minecraft:moss_block keep
execute if score stemp_band int matches 1 run setblock ~ ~2 ~ minecraft:calcite keep
execute if score stemp_arc int matches 21 if block ~ ~2 ~ minecraft:moss_block run setblock ~ ~3 ~ minecraft:flowering_azalea keep