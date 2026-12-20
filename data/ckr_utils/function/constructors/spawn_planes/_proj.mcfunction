#ckr_utils:constructors/spawn_planes/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_utils:io input

execute store result score vp_progress int run data get storage ckr_utils:io input.vp_progress
data modify storage ckr_utils:io list_planes set from storage ckr_utils:io input.list_planes
execute store result score planes_cnt int run data get storage ckr_utils:io input.planes_cnt
data modify storage vp_core:io field_center set from storage ckr_utils:io input.field_center