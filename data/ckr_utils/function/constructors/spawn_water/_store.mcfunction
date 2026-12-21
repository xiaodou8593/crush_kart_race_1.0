#ckr_utils:constructors/spawn_water/_store
# 临时对象赋值到实体对象
# 输入执行实体

data modify entity @s data.water_area_plate set from storage ckr_utils:io water_area_plate
data modify entity @s data.points set from storage math:io points
data modify entity @s data.constructor_state set from storage vp_core:io constructor_state
scoreboard players operation @s vp_progress = vp_progress int
scoreboard players operation @s fill_layer = fill_layer int
scoreboard players operation @s dfs_pause = dfs_pause int
data modify entity @s data.dfs_pause_pos_list set from storage ckr_utils:io dfs_pause_pos_list
data modify entity @s data.blossom_shore set from storage ckr_utils:io blossom_shore
data modify entity @s data.field_center set from storage vp_core:io field_center