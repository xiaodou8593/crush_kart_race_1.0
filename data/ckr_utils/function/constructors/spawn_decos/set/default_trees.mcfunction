#ckr_utils:constructors/spawn_decos/set/default_trees
# ckr_utils:constructors/spawn_decos/set/forest调用
# 只替换本局队列，赛道列表仍保留原来的装饰数据

data modify storage ckr_utils:io forest_decos set from storage ckr_decos:class track_1_trees
execute store result score @s decos_cnt run data get storage ckr_utils:io forest_decos
tag @s add ckr_forest_batch
