#ckr_utils:constructors/spawn_water/_model
# 使用临时对象构建数据模板
# 输出数据模板storage ckr_utils:io result

data modify storage ckr_utils:io result set value {water_area_plate:{}, points:[], constructor_state:0b, vp_progress:0, fill_layer:0, dfs_pause:0, dfs_pause_pos_list:[], blossom_shore:[], field_center:[0.0d, 0.0d, 0.0d]}

data modify storage ckr_utils:io result.water_area_plate set from storage ckr_utils:io water_area_plate
data modify storage ckr_utils:io result.points set from storage math:io points
data modify storage ckr_utils:io result.constructor_state set from storage vp_core:io constructor_state
execute store result storage ckr_utils:io result.vp_progress int 1 run scoreboard players get vp_progress int
execute store result storage ckr_utils:io result.fill_layer int 1 run scoreboard players get fill_layer int
execute store result storage ckr_utils:io result.dfs_pause int 1 run scoreboard players get dfs_pause int
data modify storage ckr_utils:io result.dfs_pause_pos_list set from storage ckr_utils:io dfs_pause_pos_list
data modify storage ckr_utils:io result.blossom_shore set from storage ckr_utils:io blossom_shore
data modify storage ckr_utils:io result.field_center set from storage vp_core:io field_center