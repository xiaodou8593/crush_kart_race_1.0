#ckr_utils:water_area/_model
# 使用临时对象构建数据模板
# 输出数据模板storage ckr_utils:io result

data modify storage ckr_utils:io result set value {center:[0.0d, 0.0d, 0.0d], inner_bound:[0.0d, 0.0d], outer_bound:[0.0d, 0.0d], h:0}

execute store result storage ckr_utils:io result.center[0] double 0.0001 run scoreboard players get x int
execute store result storage ckr_utils:io result.center[1] double 0.0001 run scoreboard players get y int
execute store result storage ckr_utils:io result.center[2] double 0.0001 run scoreboard players get z int
execute store result storage ckr_utils:io result.inner_bound[0] double 0.0001 run scoreboard players get a_min int
execute store result storage ckr_utils:io result.inner_bound[1] double 0.0001 run scoreboard players get b_min int
execute store result storage ckr_utils:io result.outer_bound[0] double 0.0001 run scoreboard players get a_max int
execute store result storage ckr_utils:io result.outer_bound[1] double 0.0001 run scoreboard players get b_max int
execute store result storage ckr_utils:io result.h double 0.0001 run scoreboard players get h int