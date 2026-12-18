#ckr_utils:water_area/_shulker_to
# 从潜影贝读入临时对象
# 输入entity @e[type=minecraft:shulker,tag=]

# 读入第一个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute store result score x int run data get storage math:io xyz[0] 10000
execute store result score y int run data get storage math:io xyz[1] 10000
execute store result score z int run data get storage math:io xyz[2] 10000

scoreboard players set stemp_rz int 0
# 读入第二个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute store result score b_min int run data get storage math:io xyz[0] 10000
execute store result score a_min int run data get storage math:io xyz[2] 10000
scoreboard players operation a_min int -= z int
scoreboard players operation b_min int -= x int
execute if score a_min int matches ..-1 run scoreboard players operation a_min int *= -1 int
execute if score b_min int matches ..-1 run scoreboard players operation b_min int *= -1 int
execute if score a_min int > b_min int run scoreboard players set stemp_rz int 1

# 读入第三个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute if score stemp_rz int matches 1 store result score b_min int run data get storage math:io xyz[0] 10000
execute if score stemp_rz int matches 1 run scoreboard players operation b_min int -= x int
execute if score stemp_rz int matches 1 if score b_min int matches ..-1 run scoreboard players operation b_min int *= -1 int
execute if score stemp_rz int matches 0 store result score a_min int run data get storage math:io xyz[2] 10000
execute if score stemp_rz int matches 0 run scoreboard players operation a_min int -= z int
execute if score stemp_rz int matches 0 if score a_min int matches ..-1 run scoreboard players operation a_min int *= -1 int

scoreboard players set stemp_rz int 0
# 读入第四个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute store result score b_max int run data get storage math:io xyz[0] 10000
execute store result score a_max int run data get storage math:io xyz[2] 10000
scoreboard players operation a_max int -= z int
scoreboard players operation b_max int -= x int
execute if score a_max int matches ..-1 run scoreboard players operation a_max int *= -1 int
execute if score b_max int matches ..-1 run scoreboard players operation b_max int *= -1 int
execute if score a_max int > b_max int run scoreboard players set stemp_rz int 1

# 读入第五个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute if score stemp_rz int matches 1 store result score b_max int run data get storage math:io xyz[0] 10000
execute if score stemp_rz int matches 1 run scoreboard players operation b_max int -= x int
execute if score stemp_rz int matches 1 if score b_max int matches ..-1 run scoreboard players operation b_max int *= -1 int
execute if score stemp_rz int matches 0 store result score a_max int run data get storage math:io xyz[2] 10000
execute if score stemp_rz int matches 0 run scoreboard players operation a_max int -= z int
execute if score stemp_rz int matches 0 if score a_max int matches ..-1 run scoreboard players operation a_max int *= -1 int

# 读入第六个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute store result score h int run data get storage math:io xyz[1] 10000
scoreboard players operation h int -= y int