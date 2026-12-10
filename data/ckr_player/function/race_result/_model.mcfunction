#ckr_player:race_result/_model
# 使用临时对象构建数据模板
# 输出数据模板storage ckr_player:io result

data modify storage ckr_player:io result set value {uuid:0b, vehicle_prefix:0b, total_ticks:0}

data modify storage ckr_player:io result.uuid set from storage ckr_player:io uuid
data modify storage ckr_player:io result.vehicle_prefix set from storage ckr_player:io vehicle_prefix
execute store result storage ckr_player:io result.total_ticks int 1 run scoreboard players get total_ticks int