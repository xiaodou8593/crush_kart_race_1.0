#ckr_vehicles:_init
# 初始化ckr_vehicles包

# 初始化各子模块
function ckr_vehicles:green_car/init
function ckr_vehicles:test_car/init
function ckr_vehicles:heavy_car/init

# 爆炸计时
scoreboard objectives add ckr_vehicle_explode_timer dummy

# vp_modular计数器
scoreboard players set #ckr_vehicles: vp_modular 0

# 载具名称映射表
data modify storage ckr_vehicles:io vehicle_name_table set value {}
data modify storage ckr_vehicles:io vehicle_name_table."vve_tutor:blue_car/" set value {"text":"小蓝鸭","color":"aqua","italic":false,"bold":true}
data modify storage ckr_vehicles:io vehicle_name_table."ckr_vehicles:green_car/" set value {"text":"紫晶轻绿","color":"green","italic":false}
data modify storage ckr_vehicles:io vehicle_name_table."ckr_vehicles:test_car/" set value {"text":"测试车","color":"dark_gray","italic":false}
data modify storage ckr_vehicles:io vehicle_name_table."ckr_vehicles:heavy_car/" set value {"text":"重银","color":"white","italic":false,"bold":true}

# 载具血量映射表
data modify storage ckr_vehicles:io vehicle_mhp_table set value {}
data modify storage ckr_vehicles:io vehicle_mhp_table."vve_tutor:blue_car/" set value 50
data modify storage ckr_vehicles:io vehicle_mhp_table."ckr_vehicles:green_car/" set value 100
data modify storage ckr_vehicles:io vehicle_mhp_table."ckr_vehicles:test_car/" set value 120
data modify storage ckr_vehicles:io vehicle_mhp_table."ckr_vehicles:heavy_car/" set value 135

# 载具模块列表
data modify storage ckr_vehicles:class list_vehicle_modules set value []
data modify storage ckr_vehicles:class list_vehicle_modules append value {"namespace":"vve_tutor","module_name":"blue_car","module_prefix":"vve_tutor:blue_car/"}
data modify storage ckr_vehicles:class list_vehicle_modules append value {"namespace":"ckr_vehicles","module_name":"green_car","module_prefix":"ckr_vehicles:green_car/"}
#data modify storage ckr_vehicles:class list_vehicle_modules append value {"namespace":"ckr_vehicles","module_name":"test_car","module_prefix":"ckr_vehicles:test_car/"}
data modify storage ckr_vehicles:class list_vehicle_modules append value {"namespace":"ckr_vehicles","module_name":"heavy_car","module_prefix":"ckr_vehicles:heavy_car/"}