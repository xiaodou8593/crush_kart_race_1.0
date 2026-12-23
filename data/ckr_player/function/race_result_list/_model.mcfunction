#ckr_player:race_result_list/_model
# 使用临时对象构建数据模板
# 输出数据模板storage ckr_player:io result

data modify storage ckr_player:io result set value {race_result_list:[], race_result_list_sorted:0b}

data modify storage ckr_player:io result.race_result_list set from storage ckr_player:io race_result_list
data modify storage ckr_player:io result.race_result_list_sorted set from storage ckr_player:io race_result_list_sorted