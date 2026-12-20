#vve_tutor:tunnel_x_north
# vve_tutor:tunnel_x_geo调用

scoreboard players operation grab_depth int = c_z int
scoreboard players operation grab_depth int %= 10000 int

execute if block ~ ~ ~-1 minecraft:basalt run scoreboard players add grab_depth int 10000