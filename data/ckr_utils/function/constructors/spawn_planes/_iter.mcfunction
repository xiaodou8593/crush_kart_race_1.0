#ckr_utils:constructors/spawn_planes/_iter
# 临时对象运行一次构造迭代
# 输出entity @e[tag=vp_instance]

execute unless data storage ckr_utils:io list_planes[0] run return run scoreboard players set vp_progress int 100
data modify storage vve:io input set from storage ckr_utils:io list_planes[0]
data remove storage ckr_utils:io list_planes[0]

# 生成展示实体前给平面实例编号
execute store result score vp_progress int run data get storage ckr_utils:io list_planes
scoreboard players operation vp_progress int -= planes_cnt int
scoreboard players operation vp_progress int *= -1 int
function vve:plane/_new
execute as @e[tag=result,limit=1] run function ckr_utils:constructors/spawn_planes/iter/instance
execute store success score stemp_track_1 int if entity @s[tag=ckr_track_1_build]
execute as @e[tag=result,limit=1] run function ckr_utils:constructors/spawn_planes/iter/display

# 计算构造进度
scoreboard players operation vp_progress int *= 100 int
scoreboard players operation vp_progress int /= planes_cnt int
scoreboard players operation vp_progress int > 1 int
