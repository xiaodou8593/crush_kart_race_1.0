#ckr_utils:constructors/spawn_markers/_iter
# 编辑器同步加载 list_markers 的第一段，更新进度 vp_progress
# 输入 storage ckr_utils:io list_markers、<markers_cnt,int> 和 storage vp_core:io field_center
# 新标记带 vp_instance 标签。加载失败时删除本批标记，出错的线段留在列表首位

execute unless data storage ckr_utils:io list_markers[0] run return run scoreboard players set vp_progress int 100
data modify storage ckr_utils:io input set from storage ckr_utils:io list_markers[0]

execute unless function ckr_utils:constructors/spawn_markers/iter/place run return run function ckr_utils:constructors/spawn_markers/iter/abort
data remove storage ckr_utils:io list_markers[0]
execute store result score stemp_remaining int run data get storage ckr_utils:io list_markers
function ckr_utils:constructors/spawn_markers/advance
# 比赛由 vp_core 加载场地，只有编辑器需要自行强加载
execute at @e[tag=result,limit=1] run function ckr_utils:guis/marker_edit/_pin
