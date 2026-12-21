#ckr_utils:strip_area/test/track_2/build
# 聊天栏调用

# 清空已有实例
function ckr_utils:strip_area/test/del

# 设置坐标列表
data modify storage math:io list set value []
data modify storage math:io list append value {coord_1:[0.0d,0.0d,0.0d], coord_2:[0.0d,0.0d,0.0d]}

# 遍历列表
execute if data storage math:io list[0] as 0-0-0-0-0 run function ckr_utils:strip_area/test/track_2/build_loop