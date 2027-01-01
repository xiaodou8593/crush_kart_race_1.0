#ckr_utils:constructors/spawn_markers/iter/abort
# ckr_utils:constructors/spawn_markers/_iter、main/step调用
# 只删掉出错批次已经生成的标记

execute as @e[tag=ckr_utils_track_marker] if score @s ckr_marker_batch = #batch ckr_marker_batch run function ckr_utils:track_marker/_del
tellraw @a [{"text":"路线加载失败，请检查线段模板和 48 格长度限制，出错段起点为 ","color":"red"},{"nbt":"input.start","storage":"ckr_utils:io"}]
scoreboard players set vp_progress int 100
return fail
