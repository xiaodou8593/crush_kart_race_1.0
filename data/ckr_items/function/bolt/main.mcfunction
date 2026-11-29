#ckr_items:bolt/main
# 主程序
# 输入storage ckr_items:io this_item
# 传入玩家为执行者

# 切换行为
execute store result score temp_off int if items entity @s weapon.offhand minecraft:arrow
execute store result score temp_sel int if data storage iframe:io sel{id:"minecraft:bow"}
execute unless score temp_off int = temp_sel int run function ckr_items:bolt/offhand

# 射箭行为
execute if score @s ckr_bolt_use matches 0 run return fail
scoreboard players set @s ckr_bolt_use 0

# 标记箭矢
tag @s add tmp
execute at @s as @e[type=minecraft:arrow,distance=..16] run function ckr_items:bolt/arrow_set
tag @s remove tmp

# 减少使用次数
execute store result score use_cnt int run data get storage ckr_items:io this_item.use_cnt
execute store result storage ckr_items:io this_item.use_cnt int 1 run scoreboard players remove use_cnt int 1
execute if score use_cnt int matches 1.. run return fail

# 闪电弓结束
scoreboard players set update_gui int 1
data modify storage ckr_items:io this_item.unbuy set value 1b
data modify storage ckr_items:io this_item.id set value "minecraft:white_stained_glass_pane"
data modify storage ckr_items:io this_item.components."minecraft:custom_name" set value [{"text":"闪电弓","color":"white","bold":true},{"text":" - 120金币","color":"gold"}]