#vve_tutor:tunnel_x_2
# vve_tutor:tunnel_x_geo调用

execute unless block ~ ~-2 ~ minecraft:basalt store result score sres int run scoreboard players set nvec_y int -10000
execute unless block ~ ~2 ~ minecraft:basalt store result score sres int run scoreboard players set nvec_y int 10000
execute unless block ~ ~ ~-2 minecraft:basalt store result score sres int run scoreboard players set nvec_z int -10000
execute unless block ~ ~ ~2 minecraft:basalt store result score sres int run scoreboard players set nvec_z int 10000