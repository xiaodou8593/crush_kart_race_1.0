#ckr_items:_get_list
# 获取物品列表
# 输出storage ckr_items:io result

data modify storage ckr_items:io temp_list set value []

# 添加各个道具数据模板

# 瞬间治疗
function ckr_items:heal/_gain
data modify storage ckr_items:io temp_list append from storage ckr_items:io result

# 氮气加速
function ckr_items:boost/_gain
data modify storage ckr_items:io temp_list append from storage ckr_items:io result

# 无敌护盾
function ckr_items:shield/_gain
#data modify storage ckr_items:io temp_list append from storage ckr_items:io result

# 闪电弓
function ckr_items:bolt/_gain
#data modify storage ckr_items:io temp_list append from storage ckr_items:io result

# 空物品
data modify storage ckr_items:io temp_list append value {}

data modify storage ckr_items:io result set from storage ckr_items:io temp_list