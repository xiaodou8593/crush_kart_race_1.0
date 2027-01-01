#ckr_utils:constructors/spawn_decos/main
# ckr_game:_build_async_main通过module_control调用

# 开局会给装饰构造器加两种加速标签。荧光森林只留 speed_2x，每刻生成两棵
execute if entity @s[tag=ckr_forest_decos,tag=speed_4x] run tag @s remove speed_4x
execute if entity @s[tag=ckr_forest_batch] run return run function ckr_utils:constructors/spawn_decos/main/forest
function ckr_utils:constructors/spawn_decos/_get
execute if score vp_progress int matches 0 run function ckr_utils:constructors/spawn_decos/_start
function ckr_utils:constructors/spawn_decos/_iter
function ckr_utils:constructors/spawn_decos/_store
execute if score vp_progress int matches 100 run function ckr_utils:constructors/spawn_decos/_del
