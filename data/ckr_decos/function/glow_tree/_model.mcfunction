#ckr_decos:glow_tree/_model
# 将临时对象导出为数据模板
# 输出 storage ckr_decos:io result

data modify storage ckr_decos:io result set value {coord:[0.0d,0.0d,0.0d],shape:0,rotation:0}
execute store result storage ckr_decos:io result.coord[0] double 0.0001 run scoreboard players get x int
execute store result storage ckr_decos:io result.coord[1] double 0.0001 run scoreboard players get y int
execute store result storage ckr_decos:io result.coord[2] double 0.0001 run scoreboard players get z int
execute store result storage ckr_decos:io result.shape int 1 run scoreboard players get tree_shape int
execute store result storage ckr_decos:io result.rotation int 1 run scoreboard players get rotation int
