#ckr_player:bossbar/update_name/6
# ckr_player:bossbar/_update_name调用

bossbar set ckr_player:bossbar_6 name ["",{"text":"\ue000","font":"s3:default"},{"score":{"name":"temp_hp","objective":"int"}},{"text":"   "},{"text":"\ue001","font":"s3:default"},{"score":{"name":"temp_coins","objective":"int"}},{"text":"   "},{"text":"\ue006","font":"s3:default"},{"score":{"name":"temp_laps","objective":"int"}},{"text":"/"},{"score":{"name":"ckr_laps_total","objective":"int"}}]
execute store result bossbar ckr_player:bossbar_6 value run scoreboard players get temp_hp int
execute store result bossbar ckr_player:bossbar_6 max run scoreboard players get temp_mhp int