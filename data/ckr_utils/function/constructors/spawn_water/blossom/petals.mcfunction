# 以密到疏的落瓣勾勒花丛，隔段换为金白野花。
execute unless block ~ ~ ~ grass_block run return fail
execute if score stemp_band int matches 0 run setblock ~ ~1 ~ pink_petals[flower_amount=4] keep
execute if score stemp_band int matches 1 run setblock ~ ~1 ~ wildflowers[flower_amount=4] keep
execute if block ~1 ~ ~ grass_block run setblock ~1 ~1 ~ pink_petals[flower_amount=3,facing=west] keep
execute if block ~ ~ ~1 grass_block run setblock ~ ~1 ~1 pink_petals[flower_amount=2,facing=south] keep
execute if block ~-1 ~ ~ grass_block run setblock ~-1 ~1 ~ pink_petals[facing=east] keep
execute if block ~ ~ ~-1 grass_block run setblock ~ ~1 ~-1 white_tulip keep
execute if block ~1 ~ ~1 grass_block run setblock ~1 ~1 ~1 pink_tulip keep
