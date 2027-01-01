#ckr_utils:constructors/spawn_decos/_iter
# 临时对象运行一次构造迭代
# 编辑器保留装饰实例，比赛中的荧光树直接放置方块

execute unless data storage ckr_utils:io list_decos[0] run return run scoreboard players set vp_progress int 100
data modify storage ckr_decos:io input set from storage ckr_utils:io list_decos[0]
data remove storage ckr_utils:io list_decos[0]
execute if entity @s[tag=spawn_decos] if data storage ckr_decos:io input{module_prefix:"ckr_decos:glow_tree/"} run return run function ckr_utils:constructors/spawn_decos/iter/tree

function ckr_decos:_call_new with storage ckr_decos:io input
execute as @e[tag=result,limit=1] run function ckr_utils:constructors/spawn_decos/iter/instance
function ckr_utils:constructors/spawn_decos/progress
