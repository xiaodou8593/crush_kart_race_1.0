#ckr_utils:strip_area/test/track_2/build_loop
# ckr_utils:strip_area/test/track_2/build调用

# 生成潜影贝
data modify entity @s Pos set from storage math:io list[0].coord_1
execute at @s run summon minecraft:shulker ~ ~ ~
data modify entity @s Pos set from storage math:io list[0].coord_2
execute at @s run summon minecraft:shulker ~ ~ ~
# 构建检查条带
data modify storage ckr_utils:io input set from storage ckr_utils:class strip_area_plate
function ckr_utils:strip_area/_proj
function ckr_utils:strip_area/_shulker_to
execute store result score respawn_x int run data get storage math:io list[1][0] 10000
execute store result score respawn_y int run data get storage math:io list[1][1] 10000
execute store result score respawn_z int run data get storage math:io list[1][2] 10000
scoreboard players operation index int = loop int
data modify storage ckr_utils:io run_func set from storage math:io list[2]
function ckr_utils:strip_area/_model
data modify storage ckr_utils:io input set from storage ckr_utils:io result
function ckr_utils:strip_area/_new
execute as @e[tag=result,limit=1] run function ckr_utils:strip_area/_get
function ckr_utils:strip_area/_update_display

scoreboard players add loop int 1
scoreboard players operation loop int %= temp_cnt int
data remove storage math:io list[0]
data remove storage math:io list[0]
data remove storage math:io list[0]
execute if data storage math:io list[0] run function ckr_utils:strip_area/test/track_2/build_loop