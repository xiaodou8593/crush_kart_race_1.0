#ckr_decos:_tree_light_pos
# 返回一个位置是否处于树内
# 传入执行位置

execute if block ~ ~ ~ #minecraft:leaves run return 1
execute if block ~ ~ ~ #minecraft:logs run return 1
return 0