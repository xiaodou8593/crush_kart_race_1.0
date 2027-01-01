#ckr_utils:track_marker/_model
# 把记分板中的坐标、半径和里程换算成格，写入线段模板
# 输出 storage ckr_utils:io result，复制到 input 后可调用 _new

data modify storage ckr_utils:io result set value {start:[0.0d, 0.0d, 0.0d], end:[0.0d, 0.0d, 0.0d], radius:0.0d, prefix_dist:0.0d, suffix_dist:0.0d}

execute store result storage ckr_utils:io result.start[0] double 0.0001 run scoreboard players get start_x int
execute store result storage ckr_utils:io result.start[1] double 0.0001 run scoreboard players get start_y int
execute store result storage ckr_utils:io result.start[2] double 0.0001 run scoreboard players get start_z int
execute store result storage ckr_utils:io result.end[0] double 0.0001 run scoreboard players get end_x int
execute store result storage ckr_utils:io result.end[1] double 0.0001 run scoreboard players get end_y int
execute store result storage ckr_utils:io result.end[2] double 0.0001 run scoreboard players get end_z int
execute store result storage ckr_utils:io result.radius double 0.0001 run scoreboard players get radius int
execute store result storage ckr_utils:io result.prefix_dist double 0.0001 run scoreboard players get prefix_dist int
execute store result storage ckr_utils:io result.suffix_dist double 0.0001 run scoreboard players get suffix_dist int
