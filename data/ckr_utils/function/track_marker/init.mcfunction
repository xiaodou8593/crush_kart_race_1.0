#ckr_utils:track_marker/init
# ckr_utils:_init调用

scoreboard objectives add start_x dummy
scoreboard objectives add start_y dummy
scoreboard objectives add start_z dummy
scoreboard objectives add end_x dummy
scoreboard objectives add end_y dummy
scoreboard objectives add end_z dummy
scoreboard objectives add radius dummy
scoreboard objectives add prefix_dist dummy
scoreboard objectives add suffix_dist dummy

# 创建或更新标记时算好这些值，载具查询时直接读取
scoreboard objectives add delta_x dummy
scoreboard objectives add delta_y dummy
scoreboard objectives add delta_z dummy
scoreboard objectives add seg_len dummy
scoreboard objectives add half_len dummy
scoreboard objectives add pre_dist dummy
scoreboard objectives add total_dist dummy
scoreboard objectives add fvec_x dummy
scoreboard objectives add fvec_y dummy
scoreboard objectives add fvec_z dummy

function ckr_utils:track_marker/init_operation
