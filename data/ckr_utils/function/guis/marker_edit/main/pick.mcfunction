#ckr_utils:guis/marker_edit/main/pick
# ckr_utils:guis/marker_edit/main调用
# 以玩家为执行者，用 ckr_route_pick 标记准星命中的最近路线点
# 世界实体临时记录玩家的眼睛位置和朝向，拾取结束后归位

tag @e[tag=ckr_route_pick] remove ckr_route_pick
execute at @s anchored eyes positioned ^ ^ ^ if loaded ~ ~ ~ as 0-0-0-0-0 run function ckr_utils:guis/marker_edit/main/pick/step
execute as 0-0-0-0-0 in minecraft:overworld run tp @s 0 0 0 0 0
