#ckr_utils:constructors/spawn_water/_zero
# 把临时对象的全部数据置0

data modify storage ckr_utils:io water_area_plate set value {}
data modify storage math:io points set value []
data modify storage vp_core:io constructor_state set value 0b
data modify storage ckr_utils:io dfs_pause_pos_list set value []
data modify storage ckr_utils:io blossom_shore set value []
data modify storage vp_core:io field_center set value [0.0d, 0.0d, 0.0d]
scoreboard players set vp_progress int 0
scoreboard players set fill_layer int 0
scoreboard players set dfs_pause int 0