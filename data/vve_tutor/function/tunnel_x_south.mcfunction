#vve_tutor:tunnel_x_south
# vve_tutor:tunnel_x_geo调用

scoreboard players operation grab_depth int = c_z int
scoreboard players operation grab_depth int %= 10000 int
scoreboard players operation grab_depth int *= -1 int
scoreboard players add grab_depth int 10000

execute if block ~ ~ ~1 minecraft:basalt run scoreboard players add grab_depth int 10000