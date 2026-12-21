#ckr_utils:water_area/test/print_plate
# 聊天栏执行

data modify storage vp_core:io field_center set value [-63.5d, -41.0d, 152.0d]
execute store result score vec_x int run data get storage vp_core:io field_center[0] -10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] -10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] -10000

kill @e[type=minecraft:shulker,tag=]
execute positioned -63.5 -41.0 152.0 run function ckr_utils:water_area/test/summon_shulkers
function ckr_utils:water_area/_shulker_to
function ckr_utils:water_area/_shift_vec
function ckr_utils:water_area/_model
tellraw @a ["result: ", {"nbt":"result","storage":"ckr_utils:io"}]