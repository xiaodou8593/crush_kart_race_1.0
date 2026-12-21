#ckr_utils:constructors/spawn_water/set
# ckr_utils:constructors/spawn_water/_new调用

data modify entity @s data.water_area_plate set from storage ckr_utils:io input.water_area_plate
data modify entity @s data.points set from storage ckr_utils:io input.points
data modify entity @s data.constructor_state set from storage ckr_utils:io input.constructor_state
execute store result score @s vp_progress run data get storage ckr_utils:io input.vp_progress
execute store result score @s fill_layer run data get storage ckr_utils:io input.fill_layer
execute store result score @s dfs_pause run data get storage ckr_utils:io input.dfs_pause
data modify entity @s data.dfs_pause_pos_list set from storage ckr_utils:io input.dfs_pause_pos_list
data modify entity @s data.blossom_shore set from storage ckr_utils:io input.blossom_shore
data modify entity @s data.field_center set from storage ckr_utils:io input.field_center

# 获取模块编号
scoreboard players operation @s module_id = #ckr_utils:constructors/spawn_water/ module_id