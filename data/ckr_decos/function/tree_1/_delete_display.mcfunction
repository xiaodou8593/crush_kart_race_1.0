#ckr_decos:tree_1/_delete_display
# 删除显示
# 传入世界实体为执行者

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get x int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get y int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get z int
data modify entity @s Pos set from storage math:io xyz
execute at @s run function ckr_utils:_delete_tree
execute at @s run fill ~-1 ~-1 ~-1 ~1 ~-1 ~1 air

# 区块安全
tp @s 0 0 0