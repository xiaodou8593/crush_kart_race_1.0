#ckr_player:tle/_enter
# 玩家进入超时状态
# 传入玩家为执行者

scoreboard players set @s ckr_player_tle 20
tag @s add ckr_player_tle

# 播放title
title @s title ""
title @s subtitle {"text":"Time Limit Exceeded","color":"red","bold":true}

# 添加用时记录
# 获取玩家uuid
data modify storage ckr_player:io uuid set from entity @s UUID
# 获取载具前缀
scoreboard players operation tempid int = @s ckr_vehicle_slot
execute as @e[tag=ckr_vehicle] if score @s vve_id = tempid int run scoreboard players operation inp int = @s module_id
function module_control:data/_query
data modify storage ckr_player:io vehicle_prefix set from storage module_control:io result.prefix
# 获取总用时
scoreboard players operation total_ticks int = game_timer int
function ckr_player:race_result_list/_append

# 计算成绩
scoreboard players operation inp int = game_timer int
function ckr_utils:total_time/_from_int
# 播报成绩
tellraw @a [{"selector":"@s","color":"gray"},{"text":"游戏超时！"}]
data modify storage ckr_utils:io input set value "red"
function ckr_utils:total_time/_print

schedule function ckr_player:tle/main 10t replace