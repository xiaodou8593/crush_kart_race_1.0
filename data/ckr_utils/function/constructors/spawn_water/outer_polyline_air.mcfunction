#ckr_utils:constructors/spawn_water/outer_polyline_air
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 65
# 下一刻跳转到over状态
data modify storage vp_core:io constructor_state set value "over"

# 迭代折线放置结构空位
data modify storage math:io render_command set value "setblock ~ ~ ~ minecraft:air"
execute as 0-0-0-0-0 run function math:polyline/_render_by_block