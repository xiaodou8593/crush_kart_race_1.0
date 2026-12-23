#ckr_player:race_result_table/init_operation
# ckr_player:race_result_table/init调用

execute if data storage ckr_player:io {last_track_id:""} run data modify storage ckr_player:io last_track_id set from storage ckr_game:io list_tracks[-1].id

# 默认不注册模块
return fail

# 初始化模块控制
scoreboard objectives add int dummy
execute unless score module_control_inited int matches 1 run function module_control:_init

# 注册本模块
data modify storage module_control:io input set value {prefix:"ckr_player:race_result_table/",namespace:"ckr_player"}
function module_control:data/_reg
scoreboard players operation #ckr_player:race_result_table/ module_id = res int

# 实例获得以下命令
# scoreboard players operation @s module_id = #ckr_player:race_result_table/ module_id