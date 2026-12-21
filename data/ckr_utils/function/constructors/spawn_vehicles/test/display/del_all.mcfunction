#ckr_utils:constructors/spawn_vehicles/test/display/del_all
# 聊天栏调用

execute as @e[tag=ckr_vehicle] run function module_control:_call_method {path:"_del"}