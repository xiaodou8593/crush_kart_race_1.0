#ckr_utils:constructors/spawn_markers/iter/place
# ckr_utils:constructors/spawn_markers/_iter、main/step调用
# 把场地中心加到两个端点上，再按世界坐标创建标记

execute unless function ckr_utils:track_marker/_proj run return fail
execute store result score vec_x int run data get storage vp_core:io field_center[0] 10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] 10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] 10000
function ckr_utils:track_marker/_shift_vec
function ckr_utils:track_marker/_model
data modify storage ckr_utils:io input set from storage ckr_utils:io result
return run function ckr_utils:track_marker/_new
