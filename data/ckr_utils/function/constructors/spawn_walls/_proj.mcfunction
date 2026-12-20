#ckr_utils:constructors/spawn_walls/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_utils:io input

execute store result score vp_progress int run data get storage ckr_utils:io input.vp_progress
data modify storage ckr_utils:io list_walls set from storage ckr_utils:io input.list_walls
execute store result score walls_cnt int run data get storage ckr_utils:io input.walls_cnt
data modify storage vp_core:io field_center set from storage ckr_utils:io input.field_center