#ckr_utils:guis/marker_edit/build/relax
# ckr_utils:guis/marker_edit/build/pass调用
# 执行者为连线 A->B。只在首次找到路径或找到更短的路径时更新里程
# temp_pre 和 temp_post 为 -1 时表示还没找到路径，起点到自身的距离为 0

function ckr_utils:guis/marker_edit/build/find_points

# 经 A 到达 B 的路程 = A 的 prefix_dist + AB 段长
scoreboard players set temp_pre int -1
execute if score @e[tag=ckr_route_from,limit=1] prefix_dist matches 0.. run scoreboard players operation temp_pre int = @e[tag=ckr_route_from,limit=1] prefix_dist
execute if score temp_pre int matches 0.. run scoreboard players operation temp_pre int += @s seg_len
execute if score temp_pre int matches 0.. unless score @e[tag=ckr_route_to,limit=1] prefix_dist <= temp_pre int run scoreboard players set temp_changed int 1
execute if score temp_pre int matches 0.. unless score @e[tag=ckr_route_to,limit=1] prefix_dist <= temp_pre int run scoreboard players operation @e[tag=ckr_route_to,limit=1] prefix_dist = temp_pre int

# 从 A 经 B 回到起点的路程 = AB 段长 + B 的 suffix_dist
scoreboard players set temp_post int -1
execute if score @e[tag=ckr_route_to,limit=1] suffix_dist matches 0.. run scoreboard players operation temp_post int = @e[tag=ckr_route_to,limit=1] suffix_dist
execute if score temp_post int matches 0.. run scoreboard players operation temp_post int += @s seg_len
execute if score temp_post int matches 0.. unless score @e[tag=ckr_route_from,limit=1] suffix_dist <= temp_post int run scoreboard players set temp_changed int 1
execute if score temp_post int matches 0.. unless score @e[tag=ckr_route_from,limit=1] suffix_dist <= temp_post int run scoreboard players operation @e[tag=ckr_route_from,limit=1] suffix_dist = temp_post int

tag @e[tag=ckr_route_from] remove ckr_route_from
tag @e[tag=ckr_route_to] remove ckr_route_to
