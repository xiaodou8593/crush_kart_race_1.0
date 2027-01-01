#ckr_utils:_load_track
# 读取脚下箱子第一格玻璃里的赛道，替换当前场地
# 执行者为站在箱盖上的编辑玩家。加载成功返回 1，否则返回失败

execute unless function ckr_utils:guis/track_edit/check_editor run return fail
execute unless data storage vp_core:io field_center[2] run tellraw @s "请先设置场地中心"
execute unless data storage vp_core:io field_center[2] run return fail
execute unless function ckr_utils:guis/marker_edit/_can_save run return fail

execute at @s positioned ~ ~-0.5 ~ if block ~ ~ ~ minecraft:chest run return run function ckr_utils:load_track/read
tellraw @s "请站在保存赛道的箱盖上"
return fail
