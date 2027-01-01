#ckr_utils:constructors/spawn_markers/_zero
# 重置进度和总段数，同时把 storage vp_core:io field_center 归零

scoreboard players set vp_progress int 0
data modify storage vp_core:io field_center set value [0.0d, 0.0d, 0.0d]
scoreboard players set markers_cnt int 0
