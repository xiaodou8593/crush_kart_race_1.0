#ckr_player:trigger_stats/all_rec
# ckr_player:trigger_stats/search调用

function ckr_player:race_result_list/_to_list
scoreboard players set inp int 10
function math:list/_top_n
scoreboard players set temp_cnt int 1
data modify storage math:io callback set value "ckr_player:trigger_stats/print_this"
function math:list/_iter