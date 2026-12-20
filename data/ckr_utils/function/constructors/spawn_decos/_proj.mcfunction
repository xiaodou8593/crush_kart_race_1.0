#ckr_utils:constructors/spawn_decos/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_utils:io input

execute store result score vp_progress int run data get storage ckr_utils:io input.vp_progress
data modify storage ckr_utils:io list_decos set from storage ckr_utils:io input.list_decos
execute store result score decos_cnt int run data get storage ckr_utils:io input.decos_cnt
data modify storage vp_core:io field_center set from storage ckr_utils:io input.field_center