# 岩滩留出缺口；石座与苔顶只落在实沙上。
execute unless block ~ ~1 ~ air run return fail
fill ~-2 ~ ~-1 ~2 ~ ~1 gravel replace sand
execute unless block ~-1 ~ ~ gravel run return fail
execute unless block ~1 ~ ~ gravel run return fail
execute unless block ~ ~ ~1 gravel run return fail
execute unless block ~ ~ ~-1 gravel run return fail
fill ~-1 ~1 ~ ~1 ~1 ~ andesite replace air
fill ~ ~1 ~-1 ~ ~1 ~1 mossy_cobblestone replace air
execute if score stemp_band int matches 0 run setblock ~ ~2 ~ moss_block keep
execute if score stemp_band int matches 1 run setblock ~ ~2 ~ calcite keep
execute if score stemp_arc int matches 21 if block ~ ~2 ~ moss_block run setblock ~ ~3 ~ flowering_azalea keep
