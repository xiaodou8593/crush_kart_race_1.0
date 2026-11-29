#ckr_player:guis/default/buy_success
# ckr_player:guis/default/main_slot_1调用
# ckr_player:guis/default/main_slot_2调用
# ckr_player:guis/default/main_slot_3调用
# ckr_player:guis/default/main_slot_spec调用

# 扣除金币
scoreboard players operation inp int = temp_price int
scoreboard players operation inp int *= -1 int
function ckr_player:_add_coins

execute at @s run playsound minecraft:entity.blaze.hurt player @s ~ ~ ~ 1.0 1.5
scoreboard players set update_gui int 1

# 购买状态
data modify storage ckr_items:io this_item.unbuy set value 0b

# 物品购买成功行为
execute if data storage ckr_items:io this_item.buy_success_func run function ckr_items:_call_buy_success_func with storage ckr_items:io this_item