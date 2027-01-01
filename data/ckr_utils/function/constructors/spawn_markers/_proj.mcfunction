#ckr_utils:constructors/spawn_markers/_proj
# 从构造器模板读出加载进度、总段数和场地中心
# 输入 storage ckr_utils:io input，场地中心写入 storage vp_core:io field_center

execute store result score vp_progress int run data get storage ckr_utils:io input.vp_progress
execute store result score markers_cnt int run data get storage ckr_utils:io input.markers_cnt
data modify storage vp_core:io field_center set from storage ckr_utils:io input.field_center
