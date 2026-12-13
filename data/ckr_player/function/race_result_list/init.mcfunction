#ckr_player:race_result_list/init
# 初始化race_result_list模块

execute unless data storage ckr_player:io race_result_list run data modify storage ckr_player:io race_result_list set value []
execute unless data storage ckr_player:io race_result_list_sorted run data modify storage ckr_player:io race_result_list_sorted set value 1b


function ckr_player:race_result_list/_consts

function ckr_player:race_result_list/_class

function ckr_player:race_result_list/init_operation