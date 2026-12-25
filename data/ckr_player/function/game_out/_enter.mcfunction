#ckr_player:game_out/_enter
# 玩家进入被淘汰状态
# 传入玩家为执行者

scoreboard players set @s ckr_player_game_out 20
tag @s add ckr_player_game_out

# 播放title
title @s title {"text":"Out!","color":"red","bold":true}

# 计算成绩
scoreboard players operation inp int = game_timer int
function ckr_utils:total_time/_from_int
# 播报成绩
tellraw @a [{"selector":"@s","color":"gray"},{"text":"被淘汰！"}]
data modify storage ckr_utils:io input set value "red"
function ckr_utils:total_time/_print

schedule function ckr_player:game_out/main 10t replace