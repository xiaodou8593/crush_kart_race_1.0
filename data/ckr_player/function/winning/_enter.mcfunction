#ckr_player:winning/_enter
# 玩家进入胜利状态
# 传入玩家为执行者

scoreboard players set @s ckr_player_winning 20
tag @s add ckr_player_winning

# 播放title
title @s title {"text":"Victory","color":"gold","bold":true}

# 计算成绩
scoreboard players operation inp int = game_timer int
function ckr_utils:total_time/_from_int
# 播报成绩
tellraw @a [{"selector":"@s","color":"gray"},{"text":"完成了游戏！"}]
data modify storage ckr_utils:io input set value "green"
function ckr_utils:total_time/_print

schedule function ckr_player:winning/main 10t replace