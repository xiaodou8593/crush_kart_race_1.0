#ckr_player:race_result_list/top_n_loop
# ckr_player:race_result_list/_top_n调用

data remove storage ckr_player:io race_result_list[-1]
scoreboard players remove ssloop int 1
execute if score ssloop int matches 1.. run function ckr_player:race_result_list/top_n_loop