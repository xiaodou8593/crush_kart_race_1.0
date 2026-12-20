#ckr_utils:constructors/spawn_strips/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_utils:io input

execute store result score vp_progress int run data get storage ckr_utils:io input.vp_progress
data modify storage ckr_utils:io list_strips set from storage ckr_utils:io input.list_strips
execute store result score strips_cnt int run data get storage ckr_utils:io input.strips_cnt
data modify storage vp_core:io field_center set from storage ckr_utils:io input.field_center