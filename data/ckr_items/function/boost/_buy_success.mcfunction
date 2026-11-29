#ckr_items:boost/_buy_success
# 购买成功行为
# 输入storage ckr_items:io this_item
# 传入玩家为执行者

data modify storage ckr_items:io this_item.id set value "minecraft:clay_ball"
data modify storage ckr_items:io this_item.components."minecraft:custom_name" set value [{"text":"氮气加速","color":"aqua","bold":true},{"text":" - 点击使用","color":"white","italic":false,"bold":false}]
data modify storage ckr_items:io this_item.components."minecraft:item_model" set value "minecraft:firework_rocket"