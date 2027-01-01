#ckr_utils:constructors/fillbiome/main/position
# ckr_utils:constructors/fillbiome/main调用
# 用世界实体定位到行首，整行只移动一次

execute store result score stemp_half int run data get storage ckr_utils:io fillbiome.field_size 24
execute store result score stemp_x int run data get storage ckr_utils:io fillbiome.field_center[0]
execute store result score stemp_y int run data get storage ckr_utils:io fillbiome.field_center[1]
execute store result score stemp_z int run data get storage ckr_utils:io fillbiome.field_center[2]
scoreboard players operation stemp_layer int = stemp_index int
scoreboard players operation stemp_layer int /= stemp_side int
scoreboard players operation stemp_layer int *= 48 int
scoreboard players operation stemp_row int = stemp_index int
scoreboard players operation stemp_row int %= stemp_side int
scoreboard players operation stemp_row int *= 48 int
scoreboard players operation stemp_z int -= stemp_half int
execute store result storage math:io xyz[0] double 1 run scoreboard players operation stemp_x int -= stemp_half int
execute store result storage math:io xyz[1] double 1 run scoreboard players operation stemp_y int += stemp_layer int
execute store result storage math:io xyz[2] double 1 run scoreboard players operation stemp_z int += stemp_row int
data modify entity @s Pos set from storage math:io xyz
execute at @s run function ckr_utils:constructors/fillbiome/main/row with storage ckr_utils:io fillbiome
tp @s 0 0 0
