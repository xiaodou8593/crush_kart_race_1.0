#ckr_utils:guis/marker_edit/_pin
# 强加载路线点或线段中点所在的区块
# 在目标位置执行。只标记本次新增的强加载区块，供 _clear 解除强加载

execute store success score stemp_pinned int run forceload add ~ ~
execute unless score stemp_pinned int matches 1 run return 0
summon marker ~ ~ ~ {Tags:["ckr_route_chunk"]}
