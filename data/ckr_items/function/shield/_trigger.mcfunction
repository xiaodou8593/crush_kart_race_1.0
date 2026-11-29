#ckr_items:shield/_trigger
# 触发效果函数
# 输入storage ckr_items:io this_item
# 传入玩家为执行者

execute on vehicle on vehicle run function ckr_items:shield/modify_speed

scoreboard players set update_gui int 1

execute at @s run playsound minecraft:entity.firework_rocket.large_blast_far player @a ~ ~ ~ 1.0 1.5

data modify storage ckr_items:io this_item.unbuy set value 1b
data modify storage ckr_items:io this_item.id set value "minecraft:blue_stained_glass_pane"
data modify storage ckr_items:io this_item.components."minecraft:custom_name" set value [{"text":"氮气加速","color":"aqua","bold":true},{"text":" - 20金币","color":"gold"}]
data remove storage ckr_items:io this_item.components."minecraft:item_model"