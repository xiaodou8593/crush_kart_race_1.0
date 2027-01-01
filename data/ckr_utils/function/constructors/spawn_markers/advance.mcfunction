#ckr_utils:constructors/spawn_markers/advance
# ckr_utils:constructors/spawn_markers/_iter、main/step调用

execute as @e[tag=result,limit=1] run function ckr_utils:constructors/spawn_markers/iter/accept
# 0 表示还没开始，已生成第一段时进度至少为 1
scoreboard players operation vp_progress int = markers_cnt int
scoreboard players operation vp_progress int -= stemp_remaining int
scoreboard players operation vp_progress int *= 100 int
scoreboard players operation vp_progress int /= markers_cnt int
scoreboard players operation vp_progress int > 1 int
