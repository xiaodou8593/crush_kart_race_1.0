#ckr_utils:water_area/test/build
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
data modify storage ckr_utils:io water_area_plate set from storage ckr_utils:io result
data modify storage math:io points set value []
data modify storage vp_core:io constructor_state set value "sampling"
scoreboard players set vp_progress int 0
function ckr_utils:constructors/spawn_water/_model
data modify storage ckr_utils:io input set from storage ckr_utils:io result
function ckr_utils:constructors/spawn_water/_new

execute as @e[tag=result,limit=1] run function marker_control:data/_get
data modify storage marker_control:io result.tick_func set value "ckr_utils:water_area/test/main"
execute as @e[tag=result,limit=1] run function marker_control:data/_store
tag @e[tag=result,limit=1] add entity_ticked