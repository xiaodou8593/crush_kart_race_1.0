#ckr_items:shield/main
# 无敌护盾主程序

execute if score @s ckr_invulnerable matches 1.. run return fail
# 退出无敌护盾
scoreboard players set update_gui int 1
data modify storage ckr_items:io this_item.unbuy set value 1b
data modify storage ckr_items:io this_item.id set value "minecraft:light_blue_stained_glass_pane"
data modify storage ckr_items:io this_item.components."minecraft:custom_name" set value [{"text":"无敌护盾","color":"dark_aqua","bold":true},{"text":" - 30金币","color":"gold"}]
data remove storage ckr_items:io this_item.components."minecraft:item_model"