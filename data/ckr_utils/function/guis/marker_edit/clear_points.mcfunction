#ckr_utils:guis/marker_edit/clear_points
# ckr_utils:guis/marker_edit/_clear、_build、_restore调用

kill @e[type=shulker,tag=ckr_route_new]
kill @e[type=shulker,tag=ckr_route_point]
kill @e[type=marker,tag=ckr_route_link]
scoreboard players set #id ckr_route_id 0
scoreboard players set #points ckr_route_id 0
scoreboard players reset @a ckr_route_tool
