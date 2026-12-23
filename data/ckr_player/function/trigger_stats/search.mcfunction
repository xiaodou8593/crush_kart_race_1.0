#ckr_player:trigger_stats/search
# ckr_player:trigger_tick调用

# 暂存参数
scoreboard players operation temp_state int = @s ckr_stats

# 恢复trigger状态
function ckr_player:_disable_trigger
function ckr_player:_enable_trigger

# 比赛中禁止查询
execute unless data storage vp_core:io {control_state:"waiting"} run return run tellraw @s {"text":"比赛过程中禁止查询！","color":"red"}

# 投射相应排行榜列表
execute store result storage ckr_player:io temp_index int 1 run scoreboard players get @s ckr_stats_index
function ckr_player:trigger_stats/pull_track_id with storage ckr_player:io {}
function ckr_player:race_result_table/_switch_active_id

# 排序列表
execute unless data storage ckr_player:io {race_result_list_sorted:1b} run function ckr_player:race_result_list/_sort

# 选择分支调用
execute if score temp_state int matches 1 run return run function ckr_player:trigger_stats/all_rec
execute if score temp_state int matches 2.. run return run function ckr_player:trigger_stats/vehicle_rec