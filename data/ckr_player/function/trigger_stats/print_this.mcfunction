#ckr_player:trigger_stats/print_this
# ckr_player:trigger_stats/all_rec调用
# ckr_player:trigger_stats/vehicle_rec调用
# ckr_player:trigger_stats/self调用

data modify storage ckr_player:io input set from storage math:io input
function ckr_player:race_result/_proj
function ckr_player:race_result/_to_text
tellraw @s [{"score":{"name":"temp_cnt","objective":"int"},"color":"gray"},{"text":". "},{"nbt":"result","storage":"ckr_player:io","interpret":true}]
scoreboard players add temp_cnt int 1