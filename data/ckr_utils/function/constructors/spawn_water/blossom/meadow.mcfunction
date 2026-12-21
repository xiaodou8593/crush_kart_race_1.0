#ckr_utils:constructors/spawn_water/blossom/meadow
# ckr_utils:constructors/spawn_water/blossom/rim调用

execute unless block ~ ~1 ~ minecraft:air run return fail
execute unless loaded ~-5 ~ ~-5 run return fail
execute unless loaded ~5 ~ ~5 run return fail

# 横向错开的草斑
fill ~-3 ~ ~-2 ~3 ~ ~2 minecraft:grass_block replace minecraft:sand
fill ~-2 ~ ~-3 ~1 ~ ~3 minecraft:grass_block replace minecraft:sand
execute store result score sstemp_bloom int run random value 0..9 ckr_utils:blossom
execute if score sstemp_bloom int matches 0..4 run fill ~1 ~ ~-1 ~4 ~ ~1 minecraft:grass_block replace minecraft:sand
execute if score sstemp_bloom int matches 5..9 run fill ~-3 ~ ~ ~ ~ ~4 minecraft:grass_block replace minecraft:sand
execute if score sstemp_bloom int matches 3..7 run fill ~-1 ~ ~-1 ~1 ~ ~ minecraft:moss_block replace minecraft:grass_block

# 樱树只在林带、足够大的斑块上尝试，一刻最多一次
execute if score temp_trees int matches 1 \
	if score stemp_arc int matches 0..8 \
	if score sstemp_bloom int matches 0..6 \
	if block ~-3 ~ ~ minecraft:grass_block \
	if block ~3 ~ ~ minecraft:grass_block \
	if block ~ ~ ~-3 minecraft:grass_block \
	if block ~ ~ ~3 minecraft:grass_block \
	if loaded ~-9 ~ ~-9 \
	if loaded ~9 ~ ~9 \
	if loaded ~9 ~ ~-9 \
	if loaded ~-9 ~ ~9 \
	run function ckr_utils:constructors/spawn_water/blossom/tree

# 落瓣与花卉
execute if score sstemp_bloom int matches 0..5 positioned ~-2 ~ ~1 run function ckr_utils:constructors/spawn_water/blossom/petals
execute if score sstemp_bloom int matches 4..9 positioned ~1 ~ ~-2 run function ckr_utils:constructors/spawn_water/blossom/petals
execute if score sstemp_bloom int matches 0..2 if block ~2 ~ ~1 minecraft:grass_block run setblock ~2 ~1 ~1 minecraft:flowering_azalea keep
execute if score sstemp_bloom int matches 6..8 if block ~-1 ~ ~2 minecraft:grass_block run setblock ~-1 ~1 ~2 minecraft:azalea keep
execute if score stemp_band int matches 0 if block ~2 ~ ~2 minecraft:grass_block run setblock ~2 ~1 ~2 minecraft:pink_tulip keep
execute if score stemp_band int matches 1 if block ~-2 ~ ~-2 minecraft:grass_block run setblock ~-2 ~1 ~-2 minecraft:oxeye_daisy keep
execute if score sstemp_bloom int matches 9 if block ~ ~ ~ minecraft:grass_block run setblock ~ ~1 ~ minecraft:allium keep