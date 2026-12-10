#ckr_player:race_result_list/_append
# 向列表中添加游戏记录
# 输入ckr_player:race_result{...}

function ckr_player:race_result/_model
data modify storage ckr_player:io race_result_list append from storage ckr_player:io result

# 标记未排序
data modify storage ckr_player:io race_result_list_sorted set value 0b