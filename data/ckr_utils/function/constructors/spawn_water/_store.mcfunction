#ckr_utils:constructors/spawn_water/_store
# 临时对象赋值到实体对象
# 输入执行实体

data modify entity @s data.water_area_plate set from storage ckr_utils:io water_area_plate
data modify entity @s data.points set from storage math:io points
data modify entity @s data.constructor_state set from storage vp_core:io constructor_state
scoreboard players operation @s vp_progress = vp_progress int