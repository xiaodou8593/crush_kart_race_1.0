#ckr_player:_sync_vehicle_rot
# 玩家朝向与载具朝向一致
# 传入玩家为执行者

execute on vehicle on vehicle run function math:kvec/_get
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get kvec_x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get kvec_y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get kvec_z int
data modify entity 0-0-0-0-0 Pos set from storage math:io xyz
execute positioned 0.0 0.0 0.0 facing entity 0-0-0-0-0 feet run rotate @s ~ ~