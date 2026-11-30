#ckr_utils:constructors/spawn_decos/main
# ckr_utils:constructors/spawn_decos/tick调用
# 实体对象主程序

function ckr_utils:constructors/spawn_decos/_get
execute if score vp_progress int matches 0 run function ckr_utils:constructors/spawn_decos/_start
function ckr_utils:constructors/spawn_decos/_iter
function ckr_utils:constructors/spawn_decos/_store
execute if score vp_progress int matches 100 run function ckr_utils:constructors/spawn_decos/_del