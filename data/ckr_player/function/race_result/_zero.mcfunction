#ckr_player:race_result/_zero
# 把临时对象的全部数据置0

data modify storage ckr_player:io uuid set value 0b
data modify storage ckr_player:io vehicle_prefix set value 0b
scoreboard players set total_ticks int 0