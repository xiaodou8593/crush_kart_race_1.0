#ckr_vehicles:_init
# 初始化ckr_vehicles包

# 初始化各子模块
function ckr_vehicles:green_car/init

# 爆炸计时
scoreboard objectives add ckr_vehicle_explode_timer dummy

# vp_modular计数器
scoreboard players set #ckr_vehicles: vp_modular 0

# 载具名称映射表
data modify storage ckr_vehicles:io vehicle_name_table set value {}
data modify storage ckr_vehicles:io vehicle_name_table."vve_tutor:blue_car/" set value {"text":"小蓝鸭","color":"aqua","italic":false,"bold":true}
data modify storage ckr_vehicles:io vehicle_name_table."ckr_vehicles:green_car/" set value {"text":"紫晶轻绿","color":"green","italic":false}

# 载具模块列表
data modify storage ckr_vehicles:class list_vehicle_modules set value [{"namespace":"vve_tutor","module_name":"blue_car","module_prefix":"vve_tutor:blue_car/"},{"namespace":"ckr_vehicles","module_name":"green_car","module_prefix":"ckr_vehicles:green_car/"}]