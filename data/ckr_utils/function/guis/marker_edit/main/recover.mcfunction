#ckr_utils:guis/marker_edit/main/recover
# ckr_utils:guis/marker_edit/main调用
# 赛道起点和上次放置的点可能是同一个点，删除后要分别重选

function ckr_utils:guis/marker_edit/sync_points
execute if score temp_points int matches 0 run return 0

# 起点被删了，就选离玩家最近的点当起点
execute unless entity @e[tag=ckr_route_start,limit=1] as @e[tag=ckr_route_point,sort=nearest,limit=1] run function ckr_utils:guis/marker_edit/route_point/_set_start

# 上次放的点被删了，就重新找一个末端
execute unless entity @e[tag=ckr_route_last,limit=1] run function ckr_utils:guis/marker_edit/main/recover/tail
