#ckr_utils:guis/deco_edit/place_tree_1
# ckr_utils:guis/deco_edit/main调用

# 读入数据
data modify storage math:io xyz set from entity @e[tag=ckr_tree_1_point,limit=1] Pos
execute store result score x int run data get storage math:io xyz[0] 10000
execute store result score y int run data get storage math:io xyz[1] 10000
execute store result score z int run data get storage math:io xyz[2] 10000
kill @e[tag=ckr_tree_1_point,limit=1]

# 生成实例
function ckr_decos:tree_1/_model
data modify storage ckr_decos:io input set from storage ckr_decos:io result
function ckr_decos:tree_1/_new
execute as @e[tag=result,limit=1] run function ckr_decos:tree_1/_update_display_as

# 计时器+1
function iframe:player_space/_get
execute store result score temp_cnt int run data get storage iframe:io player.deco_cnt
execute store result score @e[tag=result,limit=1] int store result storage iframe:io player.deco_cnt int 1 run scoreboard players add temp_cnt int 1
function iframe:player_space/_store