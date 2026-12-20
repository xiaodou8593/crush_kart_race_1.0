#ckr_utils:constructors/spawn_water/polyline
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 10
# 下一刻跳转到center_rec_stone状态
scoreboard players set fill_layer int 0
data modify storage vp_core:io constructor_state set value "center_rec_stone"

data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj

# 设置fill高度
scoreboard players operation stemp_h int = h int
execute store result storage ckr_utils:io temp_h int 1 run scoreboard players operation stemp_h int /= 10000 int

# 迭代折线放置结构空位
data modify storage math:io render_command set value "function ckr_utils:constructors/spawn_water/polyline_macro with storage ckr_utils:io {}"
execute as 0-0-0-0-0 run function math:polyline/_render_by_block