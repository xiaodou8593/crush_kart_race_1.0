#ckr_utils:track_marker/_set_segment
# 把连线实体放到中点，并把两端坐标存入 data.start 和 data.end，画线时无需再查路线点
# 执行者是草稿连线或赛道标记，start_x/y/z 和 end_x/y/z 已写在实体上，1 格记作 10000

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get @s start_x
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get @s start_y
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get @s start_z
data modify entity @s data.start set from storage math:io xyz
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get @s end_x
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get @s end_y
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get @s end_z
data modify entity @s data.end set from storage math:io xyz

# delta_x、delta_y、delta_z 是从起点到终点的位移，载具投影时直接读取
scoreboard players operation @s delta_x = @s end_x
scoreboard players operation @s delta_x -= @s start_x
scoreboard players operation @s delta_y = @s end_y
scoreboard players operation @s delta_y -= @s start_y
scoreboard players operation @s delta_z = @s end_z
scoreboard players operation @s delta_z -= @s start_z
execute store result storage math:io xyz[0] double 0.0001 run compute default integer ckr_utils:track_marker/_mid_x
execute store result storage math:io xyz[1] double 0.0001 run compute default integer ckr_utils:track_marker/_mid_y
execute store result storage math:io xyz[2] double 0.0001 run compute default integer ckr_utils:track_marker/_mid_z
data modify entity @s Pos set from storage math:io xyz
tag @s add ckr_route_segment
