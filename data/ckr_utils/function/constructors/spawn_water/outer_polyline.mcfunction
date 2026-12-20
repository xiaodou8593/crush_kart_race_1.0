#ckr_utils:constructors/spawn_water/outer_polyline
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 55
# 下一刻跳转到beach状态
scoreboard players set dfs_pause int 0
data modify storage ckr_utils:io dfs_pause_pos_list set value []
data modify storage vp_core:io constructor_state set value "beach"

# 迭代折线放置结构空位
data modify storage math:io render_command set value "setblock ~ ~ ~ minecraft:structure_void"
execute as 0-0-0-0-0 run function math:polyline/_render_by_block