#ckr_utils:track_marker/_new
# 在有向线段的中点创建一个赛道标记
# 输入 storage ckr_utils:io input，坐标、半径和里程的单位都是格
# {start:[0d,64d,0d],end:[6d,72d,0d],radius:20d,prefix_dist:20d,suffix_dist:30d}
# prefix_dist 是从赛道起点到 start 的最短路程，suffix_dist 是从 end 回到赛道起点的最短路程
# radius 省略时取 20 格。每段最长 48 格，载具只查周围 32 格内的标记
# 输出 @e[tag=result,limit=1] 为新标记。数据缺失或检查没通过时返回失败

tag @e[tag=result] remove result
execute unless function ckr_utils:track_marker/_proj run return fail
return run execute summon marker run function ckr_utils:track_marker/set
