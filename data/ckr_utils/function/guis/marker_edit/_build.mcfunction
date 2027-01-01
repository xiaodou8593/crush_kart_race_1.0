#ckr_utils:guis/marker_edit/_build
# 把草稿中的每条有向连线转换成一个 track_marker
# 执行者为编辑玩家。沿箭头从起点出发，要能到达每个点并返回起点
# 构建成功返回 1，失败时保留草稿

execute as @e[type=shulker,tag=ckr_route_new] at @s run function ckr_utils:guis/marker_edit/place
execute if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance,limit=1] run tellraw @s "路线已构建，请先使用“解构路线”再修改"
execute if entity @e[tag=ckr_utils_track_marker,tag=!vp_instance,limit=1] run return fail
execute unless entity @e[tag=ckr_route_start,limit=1] run tellraw @s "没有起点"
execute unless entity @e[tag=ckr_route_start,limit=1] run return fail

# 先删除缺少端点的连线，再检查段长
function ckr_utils:guis/marker_edit/sync_points
scoreboard players set temp_invalid int 0
execute as @e[tag=ckr_route_link] run function ckr_utils:guis/marker_edit/build/prepare
execute if score temp_invalid int matches 1 run tellraw @s {text:"路线点不能重合，每段最长 48 格",color:"red"}
execute if score temp_invalid int matches 1 run return fail
execute unless entity @e[tag=ckr_route_link,limit=1] run tellraw @s "路线点没有连成闭环"
execute unless entity @e[tag=ckr_route_link,limit=1] run return fail

# prefix_dist 记录从起点到各点的最短路程，suffix_dist 记录从各点回到起点的最短路程
tag @e[tag=ckr_route_from] remove ckr_route_from
tag @e[tag=ckr_route_to] remove ckr_route_to
scoreboard players reset @e[tag=ckr_route_point] prefix_dist
scoreboard players reset @e[tag=ckr_route_point] suffix_dist
scoreboard players set @e[tag=ckr_route_start,limit=1] prefix_dist 0
scoreboard players set @e[tag=ckr_route_start,limit=1] suffix_dist 0
scoreboard players operation loop int = temp_points int
function ckr_utils:guis/marker_edit/build/pass

# 报告第一个无法往返的点
execute as @e[type=shulker,tag=ckr_route_point,predicate=!ckr_utils:guis/marker_edit/round_trip,limit=1] run function ckr_utils:guis/marker_edit/build/check_point
execute if score temp_invalid int matches 1 run tellraw @s {text:"有路线点从起点无法到达，请检查连线方向",color:"red"}
execute if score temp_invalid int matches 2 run tellraw @s {text:"有路线点无法回到起点，请检查合流和闭环",color:"red"}
execute if score temp_invalid int matches 1.. run return fail

# 所有标记都生成后，再移除场上的潜影贝和连线
execute as @e[tag=ckr_route_link] run function ckr_utils:guis/marker_edit/build/bake
execute if score temp_invalid int matches 1 run return run function ckr_utils:guis/marker_edit/build/rollback
execute store result score #expected ckr_route_id if entity @e[tag=ckr_route_link]
function ckr_utils:guis/marker_edit/clear_points
tellraw @s ["路线构建完成，共 ",{"score":{"name":"#expected","objective":"ckr_route_id"}}," 段"]
return 1
