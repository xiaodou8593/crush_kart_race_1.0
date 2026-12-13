#ckr_player:race_result/_to_text
# 转换游戏记录文本
# 占用ckr_utils:total_time{...}
# 输出storage ckr_player:io result

# 玩家名
data modify entity 0-0-0-0-1 Thrower set from storage ckr_player:io uuid
execute as 0-0-0-0-1 on origin run function ckr_player:_get_name_text
data modify storage ckr_player:io result."extra" set value [{"text":" "}]
data modify storage ckr_player:io result."color" set value "white"

# 载具名
function ckr_player:race_result/append_vehicle_name with storage ckr_player:io {}

data modify storage ckr_player:io result."extra" append value {"text":": ","color":"gray"}

# 比赛用时
data modify storage ckr_utils:io input set value "aqua"
scoreboard players operation inp int = total_ticks int
function ckr_utils:total_time/_from_int
function ckr_utils:total_time/_to_text
data modify storage ckr_player:io result."extra" append from storage ckr_utils:io result