#ckr_player:race_result_list/_clear
# 清空比赛记录

data modify storage ckr_player:io race_result_list set value []
data modify storage ckr_player:io race_result_list_sorted set value 1b