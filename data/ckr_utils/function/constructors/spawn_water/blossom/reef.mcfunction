#ckr_utils:constructors/spawn_water/blossom/reef
# ckr_utils:constructors/spawn_water/blossom/deep调用

execute unless loaded ~-4 ~ ~-4 run return fail
execute unless loaded ~4 ~ ~4 run return fail
execute store result score sstemp_reef int run random value 0..9 ckr_utils:blossom
execute if score sstemp_reef int matches 0..1 run return fail

# 湖底下可能直接是虚空，不能用会下落的砂砾
fill ~-3 ~ ~-1 ~2 ~ ~1 minecraft:clay replace minecraft:stone
fill ~-1 ~ ~-2 ~1 ~ ~3 minecraft:tuff replace minecraft:stone
execute if score sstemp_reef int matches 2..5 run fill ~-2 ~ ~ ~1 ~ ~1 minecraft:prismarine replace minecraft:clay
execute if score sstemp_reef int matches 6..9 run fill ~-1 ~ ~-1 ~2 ~ ~ minecraft:sandstone replace minecraft:clay

# 水草与海泡菜
execute if block ~-2 ~ ~1 minecraft:prismarine if block ~-2 ~1 ~1 minecraft:water run setblock ~-2 ~1 ~1 minecraft:seagrass
execute if block ~1 ~ ~2 minecraft:tuff if block ~1 ~1 ~2 minecraft:water run setblock ~1 ~1 ~2 minecraft:seagrass
execute if block ~1 ~ ~-1 minecraft:sandstone if block ~1 ~1 ~-1 minecraft:water run setblock ~1 ~1 ~-1 minecraft:seagrass
execute if score sstemp_reef int matches 3..4 if block ~ ~ ~ minecraft:prismarine if block ~ ~1 ~ minecraft:water run setblock ~ ~1 ~ minecraft:sea_pickle[pickles=4,waterlogged=true]
execute if score sstemp_reef int matches 7..9 if block ~ ~ ~ minecraft:sandstone if block ~ ~1 ~ minecraft:water run setblock ~ ~1 ~ minecraft:prismarine
execute if score sstemp_reef int matches 9 if block ~ ~1 ~ minecraft:prismarine if block ~ ~2 ~ minecraft:water run setblock ~ ~2 ~ minecraft:pearlescent_froglight