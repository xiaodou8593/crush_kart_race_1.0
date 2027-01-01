#ckr_utils:constructors/spawn_decos/_del
# 销毁实体对象
# 输入执行实体

execute if entity @s[tag=ckr_forest_batch] run data remove storage ckr_utils:io forest_decos
kill @s
