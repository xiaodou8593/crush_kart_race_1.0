#ckr_utils:constructors/spawn_water/shifting
# ckr_utils:constructors/spawn_water/_iter调用

# 下一刻跳转到sampling状态
data modify storage vp_core:io constructor_state set value "sampling"

execute store result score vec_x int run data get storage vp_core:io field_center[0] 10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] 10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] 10000
data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj
function ckr_utils:water_area/_shift_vec
function ckr_utils:water_area/_model
data modify storage ckr_utils:io water_area_plate set from storage ckr_utils:io result