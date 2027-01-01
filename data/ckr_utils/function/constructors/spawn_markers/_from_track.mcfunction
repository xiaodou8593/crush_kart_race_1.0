#ckr_utils:constructors/spawn_markers/_from_track
# 读取当前赛道的段数，初始化构造进度。创建实例时再复制路线
# 输入 storage ckr_game:io list_tracks[0].marker_plates，坐标以 storage vp_core:io field_center 为原点
# 沿用当前场地中心。读取成功返回 1，缺少路线段或场地中心时返回失败，临时对象保持不变

execute unless data storage ckr_game:io list_tracks[0].marker_plates[0] run return fail
execute unless data storage vp_core:io field_center[2] run return fail

execute store result score markers_cnt int run data get storage ckr_game:io list_tracks[0].marker_plates
scoreboard players set vp_progress int 0
return 1
