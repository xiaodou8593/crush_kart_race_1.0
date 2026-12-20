#ckr_decos:torch/_delete_display
# 删除展示设置
# 传入世界实体为执行者

# 访问火把坐标
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get z int
data modify entity @s Pos set from storage math:io xyz

execute at @s run setblock ~ ~ ~ minecraft:air

# 区块安全
tp @s 0 0 0