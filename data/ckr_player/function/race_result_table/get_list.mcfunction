#ckr_player:race_result_table/get_list
# ckr_player:race_result_table/_switch_active_id调用

$execute unless data storage ckr_player:io race_result_table.$(input) run return run function ckr_player:race_result_list/_clear
$data modify storage ckr_player:io input set from storage ckr_player:io race_result_table.$(input)
function ckr_player:race_result_list/_proj