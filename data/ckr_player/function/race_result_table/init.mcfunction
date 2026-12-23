#ckr_player:race_result_table/init
# 初始化race_result_table模块

execute unless data storage ckr_player:io race_result_table run data modify storage ckr_player:io race_result_table set value {}
execute unless data storage ckr_player:io last_track_id run data modify storage ckr_player:io last_track_id set value ""

function ckr_player:race_result_table/_consts

function ckr_player:race_result_table/_class

function ckr_player:race_result_table/init_operation