#ckr_player:race_result_list/filter_loop
# ckr_player:race_result_list/_filter调用

# 调用规则函数决定是否添加
$function $(filter_func)
execute if score res int matches 1 run data modify storage math:io list append from storage ckr_player:io race_result_list[0]

# 列表转动
data modify storage ckr_player:io race_result_list append from storage ckr_player:io race_result_list[0]
data remove ckr_player:io race_result_list[0]
scoreboard players remove loop int 1
execute if score loop int matches 1.. run function ckr_player:race_result_list/filter_loop with storage ckr_player:io {}
# 列表复原
data modify storage ckr_player:io race_result_list prepend from storage ckr_player:io race_result_list[-1]
data remove storage ckr_player:io race_result_list[-1]