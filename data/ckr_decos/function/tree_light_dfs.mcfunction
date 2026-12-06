#ckr_decos:tree_light_dfs
# ckr_decos:_tree_light调用

# 边界提前返回
execute unless function ckr_decos:_tree_light_pos run return fail

# 获取当前位置
tp @s ~ ~ ~
data modify storage math:io xyz set from entity @s Pos
execute store result storage ckr_decos:io x int 1 run data get storage math:io xyz[0]
execute store result storage ckr_decos:io y int 1 run data get storage math:io xyz[1]
execute store result storage ckr_decos:io z int 1 run data get storage math:io xyz[2]
# 该位置已访问则提前返回
execute store result score res int run function ckr_decos:tree_light_visited with storage ckr_decos:io {}
execute if score res int matches 1 run return fail
# 标记该位置已访问
function ckr_decos:tree_light_vis with storage ckr_decos:io {}

# 如果是外部树叶则输出result marker
scoreboard players set res int 0
execute positioned ~-1 ~ ~ if function ckr_decos:_tree_light_pos run scoreboard players add res int 1
execute positioned ~1 ~ ~ if function ckr_decos:_tree_light_pos run scoreboard players add res int 1
execute positioned ~ ~-1 ~ if function ckr_decos:_tree_light_pos run scoreboard players add res int 1
execute positioned ~ ~1 ~ if function ckr_decos:_tree_light_pos run scoreboard players add res int 1
execute positioned ~ ~ ~-1 if function ckr_decos:_tree_light_pos run scoreboard players add res int 1
execute positioned ~ ~ ~1 if function ckr_decos:_tree_light_pos run scoreboard players add res int 1
execute if score res int matches ..5 if block ~ ~ ~ #minecraft:leaves run summon marker ~ ~ ~ {Tags:["result"]}

# 递归访问周围位置
execute positioned ~-1 ~ ~ run function ckr_decos:tree_light_dfs
execute positioned ~1 ~ ~ run function ckr_decos:tree_light_dfs
execute positioned ~ ~-1 ~ run function ckr_decos:tree_light_dfs
execute positioned ~ ~1 ~ run function ckr_decos:tree_light_dfs
execute positioned ~ ~ ~-1 run function ckr_decos:tree_light_dfs
execute positioned ~ ~ ~1 run function ckr_decos:tree_light_dfs