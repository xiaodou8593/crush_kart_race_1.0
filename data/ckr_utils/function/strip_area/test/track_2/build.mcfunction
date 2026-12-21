#ckr_utils:strip_area/test/track_2/build
# 聊天栏调用

# 清空已有实例
function ckr_utils:strip_area/test/del

# 设置坐标列表
data modify storage math:io list set value []
data modify storage math:io list append value {coord_1:[113.5d,-26.0d,163.5d],coord_2:[111.5d,-20.0d,138.5d]}
data modify storage math:io list append value [124.5d,-26.0d,149.5d]
data modify storage math:io list append value "ckr_utils:strip_area/funcs/d"
data modify storage math:io list append value {coord_1:[-11.5d,22.0d,41.5d],coord_2:[-41.5d,15.0d,43.5d]}
data modify storage math:io list append value [-25.5d,15.0d,52.5d]
data modify storage math:io list append value "ckr_utils:strip_area/funcs/a"
data modify storage math:io list append value {coord_1:[-143.5d,18.0d,222.5d],coord_2:[-118.5d,11.0d,220.5d]}
data modify storage math:io list append value [-160.5d,11.0d,208.5d]
data modify storage math:io list append value "ckr_utils:strip_area/funcs/a"
data modify storage math:io list append value {coord_1:[-57.5d,66.0d,354.5d],coord_2:[-55.5d,59.0d,373.5d]}
data modify storage math:io list append value [-47.5d,59.0d,363.5d]
data modify storage math:io list append value "ckr_utils:strip_area/funcs/e"
data modify storage math:io list append value {coord_1:[-52.5d,52.0d,89.5d],coord_2:[-72.5d,43.0d,91.5d]}
data modify storage math:io list append value [-62.5d,43.0d,81.5d]
data modify storage math:io list append value "ckr_utils:strip_area/funcs/a"

# 遍历列表
execute store result score temp_cnt int run data get storage math:io list
scoreboard players operation temp_cnt int /= 3 int
scoreboard players operation loop int = temp_cnt int
scoreboard players remove loop int 1
execute if data storage math:io list[0] as 0-0-0-0-0 run function ckr_utils:strip_area/test/track_2/build_loop