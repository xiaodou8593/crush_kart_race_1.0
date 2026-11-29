#ckr_items:shield/_buy_success
# 购买成功行为
# 输入storage ckr_items:io this_item
# 传入玩家为执行者

data modify storage ckr_items:io this_item.id set value "minecraft:clay_ball"
data modify storage ckr_items:io this_item.components."minecraft:custom_name" set value [{"text":"无敌护盾","color":"dark_aqua","bold":true},{"text":" - 生效中","color":"gray","italic":false,"bold":false}]
data modify storage ckr_items:io this_item.components."minecraft:item_model" set value "minecraft:shield"

scoreboard players set @s ckr_invulnerable 90
# 调用无敌循环
schedule function ckr_player:_invulnerable_async_main 10t replace