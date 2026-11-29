#ckr_player:guis/default/_setup_shop
# 随机抽取普通道具
# 以玩家为执行者(已经进入iframe ui)

function ckr_items:_get_list
# 列表洗牌
data modify storage math:io list set from storage ckr_items:io result
execute store result score list_n int run data get storage math:io list
scoreboard players set marker_pool_vol int 0
#function math:list/_shuffle

data modify storage ckr_player:io input set from storage math:io list[0]
function ckr_player:guis/default/_set_slot_1

data modify storage ckr_player:io input set from storage math:io list[1]
function ckr_player:guis/default/_set_slot_2

data modify storage ckr_player:io input set from storage math:io list[2]
function ckr_player:guis/default/_set_slot_3