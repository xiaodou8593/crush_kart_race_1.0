#ckr_player:race_result_table/_class
# 生成预设静态数据模板

data modify storage ckr_player:class race_track_ids set value []
data modify storage ckr_player:class race_track_ids append from storage ckr_game:io list_tracks[].id