#ckr_items:heal/_buy_success
# 购买成功行为
# 输入storage ckr_items:io this_item
# 传入玩家为执行者

data modify storage ckr_items:io this_item.id set value "minecraft:glistering_melon_slice"
data modify storage ckr_items:io this_item.components."minecraft:custom_name" set value [{"text":"瞬间治疗","color":"red","bold":true},{"text":" - 点击使用","color":"white","italic":false,"bold":false}]