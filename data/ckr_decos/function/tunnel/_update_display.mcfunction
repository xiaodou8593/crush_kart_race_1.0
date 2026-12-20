#ckr_decos:tunnel/_update_display
# 更新展示设置
# 传入世界实体为执行者

# 计算递归次数
scoreboard players operation sloop int = l int
scoreboard players add sloop int 9999
scoreboard players operation sloop int /= 10000 int

# 访问递归起始点
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get z int
data modify entity @s Pos set from storage math:io xyz

scoreboard players operation stemp_mod int = rotation int
scoreboard players operation stemp_mod int %= 2 int

# 四个方向递归
execute if score rotation int matches 0 at @s align xyz positioned ~0.5 ~0.5 ~0.5 rotated 0.0 0.0 if score sloop int matches 1.. run function ckr_decos:tunnel/update_display_loop
execute if score rotation int matches 1 at @s align xyz positioned ~0.5 ~0.5 ~0.5 rotated 90.0 0.0 if score sloop int matches 1.. run function ckr_decos:tunnel/update_display_loop
execute if score rotation int matches 2 at @s align xyz positioned ~0.5 ~0.5 ~0.5 rotated 180.0 0.0 if score sloop int matches 1.. run function ckr_decos:tunnel/update_display_loop
execute if score rotation int matches 3 at @s align xyz positioned ~0.5 ~0.5 ~0.5 rotated 270.0 0.0 if score sloop int matches 1.. run function ckr_decos:tunnel/update_display_loop

# 区块安全
tp @s 0 0 0