#ckr_utils:constructors/spawn_water/init
# 初始化spawn_water模块

# 初始化模块控制
scoreboard objectives add int dummy
execute unless score module_control_inited int matches 1 run function module_control:_init

# 注册本模块
data modify storage module_control:io input set value {prefix:"ckr_utils:constructors/spawn_water/",namespace:"ckr_utils"}
function module_control:data/_reg
scoreboard players operation #ckr_utils:constructors/spawn_water/ module_id = res int

data modify storage ckr_utils:io water_area_plate set value {}
data modify storage math:io points set value []
data modify storage vp_core:io constructor_state set value 0b

scoreboard objectives add vp_progress dummy

function ckr_utils:constructors/spawn_water/_class