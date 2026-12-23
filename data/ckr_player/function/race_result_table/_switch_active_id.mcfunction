#ckr_player:race_result_table/_switch_active_id
# 切换活跃赛道排行榜
# 输入赛道id为storage ckr_player:io input
# 占用storage ckr_player:io input

function ckr_player:race_result_list/_model
function ckr_player:race_result_table/store_list with storage ckr_player:io {}
data modify storage ckr_player:io last_track_id set from storage ckr_player:io input
function ckr_player:race_result_table/get_list with storage ckr_player:io {}