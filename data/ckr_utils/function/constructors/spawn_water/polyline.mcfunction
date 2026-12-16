#ckr_utils:constructors/spawn_water/polyline
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 10
# 下一刻跳转到center_rec_stone状态
data modify storage vp_core:io constructor_state set value "center_rec_stone"

# 迭代折线放置结构空位
data modify storage math:io render_command set value "setblock ~ ~ ~ minecraft:structure_void"
execute as 0-0-0-0-0 run function math:polyline/_render_by_block