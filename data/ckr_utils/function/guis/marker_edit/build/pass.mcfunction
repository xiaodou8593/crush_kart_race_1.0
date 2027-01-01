#ckr_utils:guis/marker_edit/build/pass
# ckr_utils:guis/marker_edit/_build调用
# N 个点的最短路径最多经过 N - 1 段。某轮没有缩短任何路程就提前结束

scoreboard players remove loop int 1
execute if score loop int matches ..0 run return 0
scoreboard players set temp_changed int 0
execute as @e[tag=ckr_route_link] run function ckr_utils:guis/marker_edit/build/relax
execute if score temp_changed int matches 1 run function ckr_utils:guis/marker_edit/build/pass
