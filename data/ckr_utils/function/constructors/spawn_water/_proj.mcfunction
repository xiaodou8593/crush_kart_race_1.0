#ckr_utils:constructors/spawn_water/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_utils:io input

data modify storage ckr_utils:io water_area_plate set from storage ckr_utils:io input.water_area_plate
data modify storage math:io points set from storage ckr_utils:io input.points
data modify storage vp_core:io constructor_state set from storage ckr_utils:io input.constructor_state
execute store result score vp_progress int run data get storage ckr_utils:io input.vp_progress
execute store result score fill_layer int run data get storage ckr_utils:io input.fill_layer
execute store result score dfs_pause int run data get storage ckr_utils:io input.dfs_pause
data modify storage ckr_utils:io dfs_pause_pos_list set from storage ckr_utils:io input.dfs_pause_pos_list
data modify storage ckr_utils:io blossom_shore set from storage ckr_utils:io input.blossom_shore
data modify storage vp_core:io field_center set from storage ckr_utils:io input.field_center