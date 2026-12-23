#ckr_player:race_result_list/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_player:io input

data modify storage ckr_player:io race_result_list set from storage ckr_player:io input.race_result_list
data modify storage ckr_player:io race_result_list_sorted set from storage ckr_player:io input.race_result_list_sorted