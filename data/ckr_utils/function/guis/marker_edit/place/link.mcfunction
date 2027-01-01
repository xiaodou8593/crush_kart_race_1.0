#ckr_utils:guis/marker_edit/place/link
# ckr_utils:guis/marker_edit/place调用
# 当前执行者是新点 B。先读取上一个点 A，再从 A 连向 B

execute as @e[tag=ckr_route_last,limit=1] run function ckr_utils:guis/marker_edit/route_point/_get
function ckr_utils:guis/marker_edit/route_point/_connect
