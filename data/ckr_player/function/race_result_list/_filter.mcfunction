#ckr_player:race_result_list/_filter
# 过滤列表（不修改原列表）
# 输入过滤规则函数指针storage ckr_player:io filter_func
# 输出storage math:io list
# 输出<list_n,int>
# 输出<list_phi,int>

data modify storage math:io list set value []

execute store result score loop int run data get storage ckr_player:io race_result_list
execute if score loop int matches 1.. run function ckr_player:race_result_list/filter_loop with storage ckr_player:io {}

execute store result score list_n int run data get storage math:io list
scoreboard players set list_phi int 0