#ckr_utils:constructors/spawn_markers/_new_from_track
# 为当前赛道创建分批加载路线的构造器
# 输入 storage ckr_game:io list_tracks[0].marker_plates 和 storage vp_core:io field_center
# 成功返回 1，输出 @e[tag=result,limit=1] 为新构造器。没有路线段或场地中心时返回失败

tag @e[tag=result] remove result
execute unless function ckr_utils:constructors/spawn_markers/_from_track run return fail
function ckr_utils:constructors/spawn_markers/_model
data modify storage ckr_utils:io input set from storage ckr_utils:io result
return run function ckr_utils:constructors/spawn_markers/_new
