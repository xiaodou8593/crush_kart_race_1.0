#ckr_player:trigger_stats/pull_track_id
# ckr_player:trigger_stats/search调用
# ckr_player:trigger_stats/self调用

$data modify storage ckr_player:io input set from storage ckr_player:class race_track_ids[$(temp_index)]
tellraw @s [{"text":"已拉取排行榜数据: ","color":"gray"}, {"nbt":"input","storage":"ckr_player:io","color":"green"}]