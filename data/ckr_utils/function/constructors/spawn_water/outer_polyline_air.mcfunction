#ckr_utils:constructors/spawn_water/outer_polyline_air
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 65
# 外边界清掉后再装饰，花岸不参与沙滩的连通性判断。
data modify storage vp_core:io constructor_state set value "blossom"

# 迭代折线移除结构空位
data modify storage math:io render_command set value "setblock ~ ~ ~ minecraft:air"
execute as 0-0-0-0-0 run function math:polyline/_render_by_block
data modify storage math:io points set value []
