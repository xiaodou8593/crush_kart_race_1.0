#ckr_decos:torch/_update_display
# 更新展示设置
# 传入世界实体为执行者

# 访问火把坐标
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get z int
data modify entity @s Pos set from storage math:io xyz

execute if score rotation int matches -1 at @s run setblock ~ ~ ~ minecraft:torch
execute if score rotation int matches 0 at @s run setblock ~ ~ ~ minecraft:wall_torch[facing="south"]
execute if score rotation int matches 1 at @s run setblock ~ ~ ~ minecraft:wall_torch[facing="west"]
execute if score rotation int matches 2 at @s run setblock ~ ~ ~ minecraft:wall_torch[facing="north"]
execute if score rotation int matches 3 at @s run setblock ~ ~ ~ minecraft:wall_torch[facing="east"]

# 区块安全
tp @s 0 0 0