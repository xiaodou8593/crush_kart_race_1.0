#ckr_utils:guis/marker_edit/main/select_pair/second
# ckr_utils:guis/marker_edit/main/select_pair调用
# 再次点到绿色的 A 就取消，点到别的点才继续

execute as @e[tag=ckr_route_pend,limit=1] run function ckr_utils:guis/marker_edit/route_point/_get
function ckr_utils:guis/marker_edit/unpend
execute unless score point_id int = temp_b int run return 1
tellraw @s "已取消选择"
return 0
