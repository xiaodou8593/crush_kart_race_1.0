# 小礁与水草簇，只占底部两格。用交错短条软化方形边缘。
execute unless loaded ~-4 ~ ~-4 run return fail
execute unless loaded ~4 ~ ~4 run return fail
execute store result score sstemp_reef int run random value 0..9 ckr_utils:blossom
execute if score sstemp_reef int matches 0..1 run return fail
fill ~-3 ~ ~-1 ~2 ~ ~1 clay replace stone
# 湖底下可能直接是虚空，不能用会下落的砂砾。
fill ~-1 ~ ~-2 ~1 ~ ~3 tuff replace stone
execute if score sstemp_reef int matches 2..5 run fill ~-2 ~ ~ ~1 ~ ~1 prismarine replace clay
execute if score sstemp_reef int matches 6..9 run fill ~-1 ~ ~-1 ~2 ~ ~ sandstone replace clay
execute if block ~-2 ~ ~1 prismarine if block ~-2 ~1 ~1 water run setblock ~-2 ~1 ~1 seagrass
execute if block ~1 ~ ~2 tuff if block ~1 ~1 ~2 water run setblock ~1 ~1 ~2 seagrass
execute if block ~1 ~ ~-1 sandstone if block ~1 ~1 ~-1 water run setblock ~1 ~1 ~-1 seagrass
execute if score sstemp_reef int matches 3..4 if block ~ ~ ~ prismarine if block ~ ~1 ~ water run setblock ~ ~1 ~ sea_pickle[pickles=4,waterlogged=true]
execute if score sstemp_reef int matches 7..9 if block ~ ~ ~ sandstone if block ~ ~1 ~ water run setblock ~ ~1 ~ prismarine
execute if score sstemp_reef int matches 9 if block ~ ~1 ~ prismarine if block ~ ~2 ~ water run setblock ~ ~2 ~ pearlescent_froglight
