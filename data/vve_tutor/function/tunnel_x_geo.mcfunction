#vve_tutor:tunnel_x_geo
# vve_tutor:tunnel_x调用

scoreboard players set nvec_x int 0
scoreboard players set nvec_y int 0
scoreboard players set nvec_z int 0

scoreboard players set sres int 0
execute unless block ~ ~-1 ~ minecraft:basalt store result score sres int run scoreboard players set nvec_y int -10000
execute unless block ~ ~1 ~ minecraft:basalt store result score sres int run scoreboard players set nvec_y int 10000
execute unless block ~ ~ ~-1 minecraft:basalt store result score sres int run scoreboard players set nvec_z int -10000
execute unless block ~ ~ ~1 minecraft:basalt store result score sres int run scoreboard players set nvec_z int 10000
execute if score sres int matches 0 run function vve_tutor:tunnel_x_2
execute if score sres int matches 0 run return run function vve_tutor:barrier_wall_up

execute if score nvec_y int matches -10000 run return run function vve_tutor:tunnel_x_down
execute if score nvec_y int matches 10000 run return run function vve_tutor:tunnel_x_up
execute if score nvec_z int matches -10000 run return run function vve_tutor:tunnel_x_north
execute if score nvec_z int matches 10000 run return run function vve_tutor:tunnel_x_south