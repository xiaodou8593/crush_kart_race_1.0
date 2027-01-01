#ckr_utils:guis/marker_edit/build/find_points
# ckr_utils:guis/marker_edit/build/relax、build/bake调用
# 从连线中点查找端点。半段最长 24 格，再多查 2 格，避免漏掉吸附到相邻方块的潜影贝

scoreboard players operation temp_a int = @s ckr_route_a
scoreboard players operation temp_b int = @s ckr_route_b
execute at @s as @e[type=shulker,tag=ckr_route_point,distance=..26] if score @s ckr_route_id = temp_a int run tag @s add ckr_route_from
execute at @s as @e[type=shulker,tag=ckr_route_point,distance=..26] if score @s ckr_route_id = temp_b int run tag @s add ckr_route_to
