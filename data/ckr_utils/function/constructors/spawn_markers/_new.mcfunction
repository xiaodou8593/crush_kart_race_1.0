#ckr_utils:constructors/spawn_markers/_new
# 按构造器模板创建 spawn_markers 实例
# 输入 storage ckr_utils:io input 和 storage ckr_game:io list_tracks[0].marker_plates
# 仅创建新批次，模板段数必须与当前路线一致。比赛中可直接调用 _new_from_track
# 成功返回 1，输出 @e[tag=result,limit=1] 为新构造器。模板不匹配或创建失败时返回失败

tag @e[tag=result] remove result
execute unless data storage ckr_game:io list_tracks[0].marker_plates[0] run return fail
execute unless data storage ckr_utils:io input.field_center[2] run return fail
execute store result score stemp_cnt int run data get storage ckr_game:io list_tracks[0].marker_plates
execute store result score stemp_expected int run data get storage ckr_utils:io input.markers_cnt
execute unless score stemp_cnt int = stemp_expected int run return fail
summon marker 0 0 0 {Tags:["vp_constructor", "spawn_markers", "result"], CustomName:"spawn_markers"}
return run execute as @e[tag=result,tag=spawn_markers,limit=1] run function ckr_utils:constructors/spawn_markers/set
