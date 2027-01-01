#ckr_utils:guis/marker_edit/main/exit
# ckr_utils:guis/marker_edit/main调用
# 构建失败时留在路线界面，iframe_update 会在下一刻补齐工具

execute if entity @e[tag=ckr_route_point,limit=1] unless function ckr_utils:guis/marker_edit/_build run return run tag @s add iframe_update
function ckr_utils:guis/track_edit/_pop_marker
