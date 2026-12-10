#ckr_player:race_result_list/_top_n
# 仅保留列表前n项元素
# 输入<inp,int>

execute store result score ssloop int run data get storage ckr_player:io race_result_list
scoreboard players operation ssloop int -= inp int
execute if score ssloop int matches 1.. run function ckr_player:race_result_list/top_n_loop