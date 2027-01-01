#ckr_utils:load_track/check_parts
# ckr_utils:load_track/read调用
# 每类模板都要有构造器需要的坐标和尺寸。缺少字段时，匹配到的数量会少于模板总数

execute unless data storage ckr_utils:io temp_incoming{plane_plates:[]} unless data storage ckr_utils:io temp_incoming.plane_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_incoming.plane_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.plane_plates[].range[3]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.plane_plates[].y
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_incoming{slope_plates:[]} unless data storage ckr_utils:io temp_incoming.slope_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_incoming.slope_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.slope_plates[].coord[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.slope_plates[].size[2]
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_incoming{wall_plates:[]} unless data storage ckr_utils:io temp_incoming.wall_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_incoming.wall_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.wall_plates[].center[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.wall_plates[].size[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.wall_plates[].nvec[2]
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_incoming{pool_plates:[]} unless data storage ckr_utils:io temp_incoming.pool_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_incoming.pool_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.pool_plates[].center[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.pool_plates[].size[1]
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_incoming{strip_plates:[]} unless data storage ckr_utils:io temp_incoming.strip_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_incoming.strip_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.strip_plates[].coord[2]
execute unless score temp_found int = temp_size int run return fail
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.strip_plates[].size[2]
execute unless score temp_found int = temp_size int run return fail

execute unless data storage ckr_utils:io temp_incoming{deco_plates:[]} unless data storage ckr_utils:io temp_incoming.deco_plates[0] run return fail
execute store result score temp_size int if data storage ckr_utils:io temp_incoming.deco_plates[]
execute store result score temp_found int if data storage ckr_utils:io temp_incoming.deco_plates[].coord[2]
execute unless score temp_found int = temp_size int run return fail

# 斜面和装饰构造器会按 module_prefix 调用函数，只接受项目已有的模块
# 只复制检查时要删元素的列表，三个列表共用 temp_preview
data modify storage ckr_utils:io temp_preview set from storage ckr_utils:io temp_incoming.slope_plates
data remove storage ckr_utils:io temp_preview[{module_prefix:"vve:slope_xp/"}]
data remove storage ckr_utils:io temp_preview[{module_prefix:"vve:slope_xn/"}]
data remove storage ckr_utils:io temp_preview[{module_prefix:"vve:slope_zp/"}]
data remove storage ckr_utils:io temp_preview[{module_prefix:"vve:slope_zn/"}]
execute if data storage ckr_utils:io temp_preview[0] run return fail

data modify storage ckr_utils:io temp_preview set from storage ckr_utils:io temp_incoming.deco_plates
data remove storage ckr_utils:io temp_preview[{module_prefix:"ckr_decos:tree_1/"}]
data remove storage ckr_utils:io temp_preview[{module_prefix:"ckr_decos:torch/"}]
data remove storage ckr_utils:io temp_preview[{module_prefix:"ckr_decos:tunnel/"}]
execute if data storage ckr_utils:io temp_preview[0] run return fail

execute if data storage ckr_utils:io temp_incoming{marker_plates:[]} run return 1
execute unless data storage ckr_utils:io temp_incoming.marker_plates[0] run return fail
data modify storage ckr_utils:io temp_preview set from storage ckr_utils:io temp_incoming.marker_plates
return run function ckr_utils:load_track/check_markers
