#ckr_utils:constructors/spawn_decos/iter/tree
# ckr_utils:constructors/spawn_decos/_iter调用

function ckr_utils:constructors/spawn_decos/tree
execute store result score vp_progress int run data get storage ckr_utils:io list_decos
scoreboard players operation vp_progress int -= decos_cnt int
scoreboard players operation vp_progress int *= -1 int
function ckr_utils:constructors/spawn_decos/progress
