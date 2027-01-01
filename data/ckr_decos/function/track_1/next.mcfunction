#ckr_decos:track_1/next
# ckr_decos:track_1/_next调用

data modify storage ckr_decos:io temp_track_id set from storage ckr_game:io list_tracks[0].id
execute if data storage ckr_decos:io {temp_track_id:"glowing_forest"} run return 1
function ckr_game:_next_track
function ckr_decos:track_1/next
