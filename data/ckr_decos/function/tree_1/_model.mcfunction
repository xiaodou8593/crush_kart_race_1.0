#ckr_decos:tree_1/_model
# 使用临时对象构建数据模板
# 输出数据模板storage ckr_decos:io result

data modify storage ckr_decos:io result set value {}
data modify storage ckr_decos:io result.coord set value [0.0d, 0.0d, 0.0d]

execute store result storage ckr_decos:io result.coord[0] double 0.0001 run scoreboard players get x int
execute store result storage ckr_decos:io result.coord[1] double 0.0001 run scoreboard players get y int
execute store result storage ckr_decos:io result.coord[2] double 0.0001 run scoreboard players get z int