# 只改沙滩顶层；横向错开的草斑，夹杂苔藓、花瓣与杜鹃。
execute unless block ~ ~1 ~ air run return fail
execute unless loaded ~-5 ~ ~-5 run return fail
execute unless loaded ~5 ~ ~5 run return fail
fill ~-3 ~ ~-2 ~3 ~ ~2 grass_block replace sand
fill ~-2 ~ ~-3 ~1 ~ ~3 grass_block replace sand
execute store result score sstemp_bloom int run random value 0..9 ckr_utils:blossom
execute if score sstemp_bloom int matches 0..4 run fill ~1 ~ ~-1 ~4 ~ ~1 grass_block replace sand
execute if score sstemp_bloom int matches 5..9 run fill ~-3 ~ ~ ~ ~ ~4 grass_block replace sand
execute if score sstemp_bloom int matches 3..7 run fill ~-1 ~ ~-1 ~1 ~ ~ moss_block replace grass_block

# 原版无蜂巢樱树。只在林带、足够大的斑块上尝试，一刻最多一次。
execute if score temp_trees int matches 1 if score stemp_arc int matches 0..8 if score sstemp_bloom int matches 0..6 \
    if block ~-3 ~ ~ grass_block if block ~3 ~ ~ grass_block if block ~ ~ ~-3 grass_block if block ~ ~ ~3 grass_block \
    if loaded ~-9 ~ ~-9 if loaded ~9 ~ ~9 if loaded ~9 ~ ~-9 if loaded ~-9 ~ ~9 run function ckr_utils:constructors/spawn_water/blossom/tree

execute if score sstemp_bloom int matches 0..5 positioned ~-2 ~ ~1 run function ckr_utils:constructors/spawn_water/blossom/petals
execute if score sstemp_bloom int matches 4..9 positioned ~1 ~ ~-2 run function ckr_utils:constructors/spawn_water/blossom/petals
execute if score sstemp_bloom int matches 0..2 if block ~2 ~ ~1 grass_block run setblock ~2 ~1 ~1 flowering_azalea keep
execute if score sstemp_bloom int matches 6..8 if block ~-1 ~ ~2 grass_block run setblock ~-1 ~1 ~2 azalea keep
execute if score stemp_band int matches 0 if block ~2 ~ ~2 grass_block run setblock ~2 ~1 ~2 pink_tulip keep
execute if score stemp_band int matches 1 if block ~-2 ~ ~-2 grass_block run setblock ~-2 ~1 ~-2 oxeye_daisy keep
execute if score sstemp_bloom int matches 9 if block ~ ~ ~ grass_block run setblock ~ ~1 ~ allium keep
