#ckr_player:tle/_enter
# 玩家进入超时状态
# 传入玩家为执行者

scoreboard players set @s ckr_player_tle 20
tag @s add ckr_player_tle

# 播放title
title @s title ""
title @s subtitle {"text":"Time Limit Exceeded","color":"red","bold":true}

# 计算成绩
scoreboard players operation inp int = game_timer int
function ckr_utils:total_time/_from_int
# 播报成绩
tellraw @a [{"selector":"@s","color":"gray"},{"text":"游戏超时！"}]
data modify storage ckr_utils:io input set value "red"
function ckr_utils:total_time/_print

schedule function ckr_player:tle/main 10t replace