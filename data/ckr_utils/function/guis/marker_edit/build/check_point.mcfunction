#ckr_utils:guis/marker_edit/build/check_point
# ckr_utils:guis/marker_edit/_build调用
# 只对找到的第一个问题点执行。1 表示从起点到不了这里，2 表示从这里回不去

execute unless score @s prefix_dist matches 0.. run return run scoreboard players set temp_invalid int 1
scoreboard players set temp_invalid int 2
