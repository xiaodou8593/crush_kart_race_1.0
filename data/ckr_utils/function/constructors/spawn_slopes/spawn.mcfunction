#ckr_utils:constructors/spawn_slopes/spawn
# ckr_utils:constructors/spawn_slopes/_iter调用
# 宏参数 module_prefix 指定 VVE 坡道模块

$function $(module_prefix)_new
execute as @e[tag=result,limit=1] run function ckr_utils:constructors/spawn_slopes/spawn/instance with storage vve:io input
execute store success score stemp_track_1 int if entity @s[tag=ckr_track_1_build]
execute as @e[tag=result,limit=1] run function ckr_utils:constructors/spawn_slopes/spawn/display
