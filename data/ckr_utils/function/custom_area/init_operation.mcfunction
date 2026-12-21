#ckr_utils:custom_area/init_operation
# ckr_utils:custom_area/init调用

# 默认不注册模块
#return fail

# 初始化模块控制
scoreboard objectives add int dummy
execute unless score module_control_inited int matches 1 run function module_control:_init

# 注册本模块
data modify storage module_control:io input set value {prefix:"ckr_utils:custom_area/",namespace:"ckr_utils"}
function module_control:data/_reg
scoreboard players operation #ckr_utils:custom_area/ module_id = res int

# 实例获得以下命令
# scoreboard players operation @s module_id = #ckr_utils:custom_area/ module_id

# 分配实例编号
scoreboard objectives add ckr_utils_custom_area_id dummy
scoreboard players set #id ckr_utils_custom_area_id -1

# 计时记分板
scoreboard objectives add ckr_utils_custom_area_info dummy