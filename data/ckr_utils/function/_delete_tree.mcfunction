#ckr_utils:_delete_tree
# 从当前位置开始，运行DFS搜索，删除一棵树
# 传入执行位置

scoreboard players set res int 0
execute if block ~ ~ ~ #ckr_decos:tree_light run scoreboard players set res int 1
execute if block ~ ~ ~ #minecraft:leaves run scoreboard players set res int 1
execute if block ~ ~ ~ #minecraft:logs run scoreboard players set res int 1
execute if score res int matches 0 run return fail
setblock ~ ~ ~ air
# 东南西北上下继续搜索
execute positioned ~-1 ~ ~ run function ckr_utils:_delete_tree
execute positioned ~1 ~ ~ run function ckr_utils:_delete_tree
execute positioned ~ ~-1 ~ run function ckr_utils:_delete_tree
execute positioned ~ ~1 ~ run function ckr_utils:_delete_tree
execute positioned ~ ~ ~-1 run function ckr_utils:_delete_tree
execute positioned ~ ~ ~1 run function ckr_utils:_delete_tree

# 斜对角继续搜索
execute positioned ~-1 ~-1 ~ run function ckr_utils:_delete_tree
execute positioned ~1 ~-1 ~ run function ckr_utils:_delete_tree
execute positioned ~-1 ~1 ~ run function ckr_utils:_delete_tree
execute positioned ~1 ~1 ~ run function ckr_utils:_delete_tree

execute positioned ~-1 ~ ~-1 run function ckr_utils:_delete_tree
execute positioned ~1 ~ ~-1 run function ckr_utils:_delete_tree
execute positioned ~-1 ~ ~1 run function ckr_utils:_delete_tree
execute positioned ~1 ~ ~1 run function ckr_utils:_delete_tree

execute positioned ~ ~-1 ~-1 run function ckr_utils:_delete_tree
execute positioned ~ ~1 ~-1 run function ckr_utils:_delete_tree
execute positioned ~ ~-1 ~1 run function ckr_utils:_delete_tree
execute positioned ~ ~1 ~1 run function ckr_utils:_delete_tree

# 体对角继续搜索
execute positioned ~-1 ~-1 ~-1 run function ckr_utils:_delete_tree
execute positioned ~-1 ~-1 ~1 run function ckr_utils:_delete_tree
execute positioned ~-1 ~1 ~-1 run function ckr_utils:_delete_tree
execute positioned ~-1 ~1 ~1 run function ckr_utils:_delete_tree
execute positioned ~1 ~-1 ~-1 run function ckr_utils:_delete_tree
execute positioned ~1 ~-1 ~1 run function ckr_utils:_delete_tree
execute positioned ~1 ~1 ~-1 run function ckr_utils:_delete_tree
execute positioned ~1 ~1 ~1 run function ckr_utils:_delete_tree