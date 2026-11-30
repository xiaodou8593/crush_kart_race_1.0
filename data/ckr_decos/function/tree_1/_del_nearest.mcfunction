#ckr_decos:tree_1/_del_nearest
# 删除距离执行者位置最近的实例
# 传入执行者

data modify storage math:io xyz set from entity @s Pos
execute store result score x int run data get storage math:io xyz[0] 10000
execute store result score y int run data get storage math:io xyz[1] 10000
execute store result score z int run data get storage math:io xyz[2] 10000
scoreboard players set res int 2147483647
tag @e[tag=result] remove result
execute as @e[tag=ckr_decos_tree_1] run function ckr_decos:tree_1/del_nearest
execute as @e[tag=result,limit=1] run function ckr_decos:tree_1/_delete_display_as
execute as @e[tag=result,limit=1] run function ckr_decos:tree_1/_del