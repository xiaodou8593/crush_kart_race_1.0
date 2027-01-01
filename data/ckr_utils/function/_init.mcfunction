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
function ckr_utils:constructors/spawn_markers/init
function ckr_utils:guis/marker_edit/init
function ckr_utils:custom_area/init
function ckr_utils:strip_area/init
function ckr_utils:water_area/init
function ckr_utils:wall_area/init
function ckr_utils:pool_area/init
function ckr_utils:track_marker/init
function ckr_utils:total_time/init

execute if data storage ckr_utils:io air_init.done run return fail
# 空气区域
scoreboard players set x int -300000
scoreboard players set y int -64
scoreboard players set z int 0
scoreboard players set d int 1
scoreboard players set h int 300
scoreboard players set l int 1
function math:block_space/_model
data modify storage ckr_utils:io air_init set from storage math:io result
data modify storage math:io render_command set value "fill ~ ~ ~ ~31 ~ ~31 minecraft:air"
function math:block_space/_render_async_start
data modify storage ckr_utils:io air_init.render_progress set from storage math:io render_progress
# 强加载区块
execute as @e[tag=math_marker,limit=1] run function ckr_utils:air_init