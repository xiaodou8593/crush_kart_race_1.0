#ckr_decos:glow_tree/init_operation
# ckr_decos:glow_tree/init调用

execute unless score module_control_inited int matches 1 run function module_control:_init
data modify storage module_control:io input set value {prefix:"ckr_decos:glow_tree/",namespace:"ckr_decos"}
function module_control:data/_reg
scoreboard players operation #ckr_decos:glow_tree/ module_id = res int
