#ckr_decos:_tree_light_pos
# 判断一个位置是否属于树内部
# 传入执行位置
# 返回属于内部?1:0

execute if block ~ ~ ~ #minecraft:leaves run return 1
execute if block ~ ~ ~ #minecraft:logs run return 1
return 0