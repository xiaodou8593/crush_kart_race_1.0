#ckr_items:bolt/_buy_success
# 购买成功行为
# 输入storage ckr_items:io this_item
# 传入玩家为执行者

data modify storage ckr_items:io this_item.use_cnt set value 12
data modify storage ckr_items:io this_item.id set value "minecraft:bow"
data modify storage ckr_items:io this_item.components."minecraft:custom_name" set value {"text":"闪电弓","color":"white","bold":true}

scoreboard players set @s ckr_bolt_use 0