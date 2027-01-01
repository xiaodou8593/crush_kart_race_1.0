#ckr_utils:guis/marker_edit/restore/spawn
# ckr_utils:guis/marker_edit/restore/point调用
# 执行者为新召唤的潜影贝。math:io xyz 存的是端点的世界坐标

tag @s add ckr_route_match
data modify entity @s Pos set from storage math:io xyz
function ckr_utils:guis/marker_edit/route_point/_register
