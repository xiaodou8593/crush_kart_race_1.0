#ckr_utils:constructors/spawn_decos/main/forest
# ckr_utils:constructors/spawn_decos/main调用
# 每次只读一棵树，生成后更新构造进度

execute unless data storage ckr_utils:io forest_decos[0] run return run function ckr_utils:constructors/spawn_decos/_del
data modify storage ckr_decos:io input set from storage ckr_utils:io forest_decos[0]
data modify storage vp_core:io field_center set from entity @s data.field_center
function ckr_utils:constructors/spawn_decos/tree
data remove storage ckr_utils:io forest_decos[0]

scoreboard players operation decos_cnt int = @s decos_cnt
execute store result score vp_progress int run data get storage ckr_utils:io forest_decos
scoreboard players operation vp_progress int -= decos_cnt int
scoreboard players operation vp_progress int *= -1 int
function ckr_utils:constructors/spawn_decos/progress
scoreboard players operation @s vp_progress = vp_progress int
execute if score vp_progress int matches 100 run function ckr_utils:constructors/spawn_decos/_del
