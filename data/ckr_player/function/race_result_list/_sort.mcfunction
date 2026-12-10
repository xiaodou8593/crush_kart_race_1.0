#ckr_player:race_result_list/_sort
# 对游戏记录列表进行排序

data modify storage math:io list set from storage ckr_player:io race_result_list
execute store result score list_n int run data get storage math:io list
# 排序规则
data modify storage math:io sort_cmp set value "ckr_player:race_result_list/sort_cmp"
function math:list/_sort
data modify storage ckr_player:io race_result_list set from storage math:io list

# 标记已排序
data modify storage ckr_player:io race_result_list_sorted set value 1b