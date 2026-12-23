#ckr_player:trigger_stats/switch_track_id
# ckr_player:trigger_stats/next调用
# ckr_player:trigger_stats/last调用

$data modify storage ckr_player:io input set from storage ckr_player:class race_track_ids[$(temp_index)]
tellraw @s [{"text":"切换到排行榜: ","color":"gray"}, {"nbt":"input","storage":"ckr_player:io","color":"green"}]