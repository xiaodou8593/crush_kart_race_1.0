#ckr_utils:track_marker/init_operation
# ckr_utils:track_marker/init调用

scoreboard objectives add int dummy
execute unless score module_control_inited int matches 1 run function module_control:_init

data modify storage module_control:io input set value {prefix:"ckr_utils:track_marker/",namespace:"ckr_utils"}
function module_control:data/_reg
scoreboard players operation #ckr_utils:track_marker/ module_id = res int
