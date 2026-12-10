#ckr_player:race_result/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_player:io input

data modify storage ckr_player:io uuid set from storage ckr_player:io input.uuid
data modify storage ckr_player:io vehicle_prefix set from storage ckr_player:io input.vehicle_prefix
execute store result score total_ticks int run data get storage ckr_player:io input.total_ticks