#ckr_decos:tunnel/_shulker_to
# 从潜影贝读入临时对象
# 输入entity @e[type=minecraft:shulker,tag=]

# 读入第一个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute store result score x int run data get storage math:io xyz[0] 10000
execute store result score y int run data get storage math:io xyz[1] 10000
execute store result score z int run data get storage math:io xyz[2] 10000

# 读入第二个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute store result score stemp_x int run data get storage math:io xyz[0] 10000
execute store result score stemp_z int run data get storage math:io xyz[2] 10000

execute store result score stemp_x_abs int run scoreboard players operation stemp_x int -= x int
execute store result score stemp_z_abs int run scoreboard players operation stemp_z int -= z int
execute if score stemp_x_abs int matches ..-1 run scoreboard players operation stemp_x_abs int *= -1 int
execute if score stemp_z_abs int matches ..-1 run scoreboard players operation stemp_z_abs int *= -1 int

scoreboard players operation l int = stemp_x_abs int
scoreboard players operation l int > stemp_z_abs int

execute if score stemp_z_abs int = l int if score stemp_z int matches 1.. run scoreboard players set rotation int 0
execute if score stemp_z_abs int = l int if score stemp_z int matches ..0 run scoreboard players set rotation int 2
execute if score stemp_x_abs int = l int if score stemp_x int matches 1.. run scoreboard players set rotation int 3
execute if score stemp_x_abs int = l int if score stemp_x int matches ..0 run scoreboard players set rotation int 1