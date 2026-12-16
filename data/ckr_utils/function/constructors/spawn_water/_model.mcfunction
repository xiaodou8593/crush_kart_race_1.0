#ckr_utils:constructors/spawn_water/_model
# 使用临时对象构建数据模板
# 输出数据模板storage ckr_utils:io result

data modify storage ckr_utils:io result set value {water_area_plate:{}, points:[], constructor_state:0b, vp_progress:0}

data modify storage ckr_utils:io result.water_area_plate set from storage ckr_utils:io water_area_plate
data modify storage ckr_utils:io result.points set from storage math:io points
data modify storage ckr_utils:io result.constructor_state set from storage vp_core:io constructor_state
execute store result storage ckr_utils:io result.vp_progress int 1 run scoreboard players get vp_progress int