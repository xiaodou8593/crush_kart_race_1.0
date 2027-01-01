#ckr_utils:constructors/spawn_decos/set/forest
# ckr_utils:constructors/spawn_decos/set调用
# 原版布局使用荧光树模板。自定义布局按编辑者保存的内容生成

execute if entity @e[tag=ckr_forest_batch,limit=1] run return 0
execute if function ckr_decos:track_1/_is_original run return run function ckr_utils:constructors/spawn_decos/set/default_trees
execute store result score stemp_trees int if data storage ckr_utils:io input.list_decos[{module_prefix:"ckr_decos:glow_tree/"}]
execute unless score stemp_trees int matches 1.. run return 0
execute unless score stemp_trees int = @s decos_cnt run return 0

data modify storage ckr_utils:io forest_decos set from storage ckr_utils:io input.list_decos
tag @s add ckr_forest_batch
