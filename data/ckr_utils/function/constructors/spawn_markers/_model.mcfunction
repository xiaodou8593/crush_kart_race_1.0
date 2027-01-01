#ckr_utils:constructors/spawn_markers/_model
# 把当前进度、总段数和场地中心写成构造器模板
# 输出 storage ckr_utils:io result

data modify storage ckr_utils:io result set value {vp_progress:0, markers_cnt:0, field_center:[0.0d, 0.0d, 0.0d]}

execute store result storage ckr_utils:io result.vp_progress int 1 run scoreboard players get vp_progress int
execute store result storage ckr_utils:io result.markers_cnt int 1 run scoreboard players get markers_cnt int
data modify storage ckr_utils:io result.field_center set from storage vp_core:io field_center
