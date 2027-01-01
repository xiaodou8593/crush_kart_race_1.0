#ckr_utils:guis/marker_edit/place
# ckr_utils:guis/marker_edit/main、_build调用，新放置的潜影贝为执行者

execute if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance,limit=1] run tellraw @p "请先使用“解构路线”再放置路线点"
execute if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance,limit=1] run return run kill @s
function ckr_utils:guis/marker_edit/unpend

data modify storage math:io xyz set from entity @s Pos
execute store result score x int run data get storage math:io xyz[0] 10000
execute store result score y int run data get storage math:io xyz[1] 10000
execute store result score z int run data get storage math:io xyz[2] 10000
function ckr_utils:guis/marker_edit/route_point/_register

# 第一个点就是起点，之后的点接在上一个放的点后面
execute unless entity @e[tag=ckr_route_start,limit=1] run function ckr_utils:guis/marker_edit/route_point/_set_start
execute if entity @e[tag=ckr_route_last,limit=1] run function ckr_utils:guis/marker_edit/place/link
function ckr_utils:guis/marker_edit/route_point/_set_last
