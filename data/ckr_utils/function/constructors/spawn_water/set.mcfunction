#ckr_utils:constructors/spawn_water/set
# ckr_utils:constructors/spawn_water/_new调用

data modify entity @s data.water_area_plate set from storage ckr_utils:io input.water_area_plate
data modify entity @s data.points set from storage ckr_utils:io input.points
data modify entity @s data.constructor_state set from storage ckr_utils:io input.constructor_state
execute store result score @s vp_progress run data get storage ckr_utils:io input.vp_progress

# 获取模块编号
scoreboard players operation @s module_id = #ckr_utils:constructors/spawn_water/ module_id