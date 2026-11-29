#ckr_utils:pool_area/_place_a_light
# 生成一个光源方块
# 输入光源方块id, storage ckr_utils:io input
# 传入世界实体为执行者

# 迭代随机数，获取随机x坐标
scoreboard players operation stemp_max int = d int
scoreboard players operation stemp_max int *= 2 int
execute store result score vec_x int run random value 0..2147483646 ckr_utils:pool_rand
scoreboard players operation vec_x int %= stemp_max int
scoreboard players operation vec_x int -= d int
scoreboard players operation vec_x int += x int

scoreboard players operation vec_y int = y int
scoreboard players add vec_y int 10000

# 迭代随机数，获取随机z坐标
scoreboard players operation stemp_max int = l int
scoreboard players operation stemp_max int *= 2 int
execute store result score vec_z int run random value 0..2147483646 ckr_utils:pool_rand
scoreboard players operation vec_z int %= stemp_max int
scoreboard players operation vec_z int -= l int
scoreboard players operation vec_z int += z int

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get vec_x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get vec_y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get vec_z int
data modify entity @s Pos set from storage math:io xyz
execute at @s run function ckr_utils:pool_area/place_a_light with storage ckr_utils:io {}

# 区块安全
tp @s 0 0 0