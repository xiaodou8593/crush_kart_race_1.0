#ckr_player:trigger_stats/last
# ckr_player:trigger_tick调用

# 恢复trigger状态
function ckr_player:_disable_trigger
function ckr_player:_enable_trigger

# 切换赛道index
execute store result score temp_cnt int run data get storage ckr_player:class race_track_ids
scoreboard players remove @s ckr_stats_index 1
scoreboard players operation @s ckr_stats_index %= temp_cnt int

execute store result storage ckr_player:io temp_index int 1 run scoreboard players get @s ckr_stats_index
function ckr_player:trigger_stats/switch_track_id with storage ckr_player:io {}