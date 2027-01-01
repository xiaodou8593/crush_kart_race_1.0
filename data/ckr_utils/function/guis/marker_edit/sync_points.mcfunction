#ckr_utils:guis/marker_edit/sync_points
# ckr_utils:guis/marker_edit/main/recover、_build调用
# 放点时已经更新 #points。点数不符时，才需要逐条检查连线是否缺少端点

execute store result score temp_points int if entity @e[type=shulker,tag=ckr_route_point]
execute if score temp_points int = #points ckr_route_id run return 0

# 旧存档没有 #points，首次检查时为已有的赛道标记补上端点坐标
execute unless score #points ckr_route_id matches 0.. as @e[tag=ckr_utils_track_marker,tag=!ckr_route_segment] run function ckr_utils:track_marker/_set_segment
execute as @e[tag=ckr_route_link] run function ckr_utils:guis/marker_edit/sync_points/check
execute as 0-0-0-0-0 in minecraft:overworld run tp @s 0 0 0 0 0
scoreboard players operation #points ckr_route_id = temp_points int
