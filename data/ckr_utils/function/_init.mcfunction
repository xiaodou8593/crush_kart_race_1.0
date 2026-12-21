#ckr_utils:_init
# 初始化各工具模块

scoreboard players set -100 int -100
scoreboard players set 20000 int 20000
scoreboard players set 30000 int 30000
scoreboard players set 40000 int 40000
scoreboard players set 50000 int 50000

# 伤害随机序列
random reset ckr_utils:gen_rand 0 false true
# 获取随机数: random value 0..2147483646 ckr_utils:gen_rand

scoreboard objectives add ckr_vehicle_slot dummy

data modify storage ckr_utils:io rec set value [{}]

function ckr_utils:constructors/spawn_slopes/init
function ckr_utils:constructors/spawn_planes/init
function ckr_utils:constructors/spawn_strips/init
function ckr_utils:constructors/iter_vehicles/init
function ckr_utils:constructors/spawn_vehicles/init
function ckr_utils:constructors/vehicle_setup/init
function ckr_utils:constructors/spawn_pools/init
function ckr_utils:constructors/spawn_walls/init
function ckr_utils:constructors/spawn_water/init
function ckr_utils:constructors/spawn_decos/init
function ckr_utils:custom_area/init
function ckr_utils:strip_area/init
function ckr_utils:water_area/init
function ckr_utils:wall_area/init
function ckr_utils:pool_area/init
function ckr_utils:total_time/init