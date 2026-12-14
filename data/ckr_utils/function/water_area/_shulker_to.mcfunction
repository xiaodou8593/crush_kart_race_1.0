#ckr_utils:water_area/_shulker_to
# 从潜影贝读入临时对象
# 输入entity @e[type=minecraft:shulker,tag=]

# 读入第一个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute store result score stemp_x1 int run data get storage math:io xyz[0] 10000
execute store result score stemp_y1 int run data get storage math:io xyz[1] 10000
execute store result score stemp_z1 int run data get storage math:io xyz[2] 10000

# 读入第二个坐标
tag @e[type=minecraft:shulker,limit=1,tag=] add tmp
data modify storage math:io xyz set from entity @e[tag=tmp,limit=1] Pos
kill @e[tag=tmp,limit=1]
execute store result score stemp_x2 int run data get storage math:io xyz[0] 10000
execute store result score stemp_y2 int run data get storage math:io xyz[1] 10000
execute store result score stemp_z2 int run data get storage math:io xyz[2] 10000