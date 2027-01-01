#ckr_utils:constructors/spawn_markers/iter/accept
# ckr_utils:constructors/spawn_markers/advance调用
# 加载失败时按批次编号回滚

scoreboard players operation @s ckr_marker_batch = #batch ckr_marker_batch
tag @s add vp_instance
