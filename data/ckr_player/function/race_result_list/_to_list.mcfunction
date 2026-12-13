#ckr_player:race_result_list/_to_list
# 输出列表（不修改原列表）
# 输出storage math:io list
# 输出<list_n,int>
# 输出<list_phi,int>

data modify storage math:io list set from storage ckr_player:io race_result_list
execute store result score list_n int run data get storage math:io list
scoreboard players set list_phi int 0