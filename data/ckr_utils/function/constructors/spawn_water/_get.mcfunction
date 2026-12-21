#ckr_utils:constructors/spawn_water/_get
# 实体对象赋值到临时对象
# 输入执行实体

data modify storage ckr_utils:io water_area_plate set from entity @s data.water_area_plate
data modify storage math:io points set from entity @s data.points
data modify storage vp_core:io constructor_state set from entity @s data.constructor_state
scoreboard players operation vp_progress int = @s vp_progress
scoreboard players operation fill_layer int = @s fill_layer
scoreboard players operation dfs_pause int = @s dfs_pause
data modify storage ckr_utils:io dfs_pause_pos_list set from entity @s data.dfs_pause_pos_list
data modify storage ckr_utils:io blossom_shore set from entity @s data.blossom_shore
data modify storage vp_core:io field_center set from entity @s data.field_center