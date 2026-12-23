#ckr_player:race_result_table/test/sync_old

data modify storage ckr_player:io race_result_table set value {}
function ckr_player:race_result_table/_class
data modify storage ckr_player:io last_track_id set value "glowing_forest"
data modify storage ckr_player:io input set value "glowing_forest"
function ckr_player:race_result_table/_switch_active_id