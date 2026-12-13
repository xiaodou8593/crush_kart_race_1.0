#ckr_vehicles:green_car/main_c
# ckr_vehicles:green_car/tick调用
# 实体对象主程序

# 局部摩擦常量
scoreboard players operation vve_grab_friction int >< ckr_vehicles_green_car_f int
scoreboard players operation vve_grab_friction_tan int >< ckr_vehicles_green_car_ft int

function ckr_vehicles:green_car/_get
# 运动学迭代
execute as 0-0-0-0-0 run function vve:object/_iter_motion
# 介质探测
tag @s add tmp
execute as 0-0-0-0-0 run function ckr_vehicles:_iter_cpoints_plane
tag @s remove tmp
# 力学迭代
scoreboard players operation vy int -= vve_gravity int
# 获取位移点数量
execute store result score shift_cnt int run data get storage vve:io shift_points
# 介质响应
execute if score shift_response int matches 1 if score surface int matches 0 if score shift_cnt int matches ..2 run function vve:object/_apply_shift
execute if score impulse_response int matches 1 run function vve:object/_apply_impulse_f
execute if score couple_response int matches 1 as 0-0-0-0-0 run function vve:box_object/_apply_couple
# 姿态角速度修正
tag @s[tag=vve_surface] remove vve_surface
execute if score shift_cnt_front int matches 1.. run tag @s add vve_surface
execute if score shift_cnt int matches 3.. run scoreboard players set surface int 1
execute if score surface int matches 1 as 0-0-0-0-0 run function vve:vehicle/_regular
execute if score surface int matches 0 if score shift_cnt int matches 0 if score grab_layer_response int matches 3.. if score grab_layer_receiver_v_norm int < grab_layer_regular_v int as 0-0-0-0-0 run function vve:object/_regular
# 飞行姿态控制
execute if entity @s[tag=ckr_gliding] on passengers if entity @s[type=minecraft:item_display] run function ckr_gliders:glassier/main
function vve:vehicle/_apply_friction_side
#function vve:object/_apply_friction
# 按键控制
execute on passengers if entity @s[type=minecraft:interaction] run function ckr_vehicles:green_car/control/get_signal
execute if entity @s[tag=vve_surface] run function ckr_vehicles:green_car/control/main_surface
execute if entity @s[tag=!vve_surface] run function ckr_vehicles:green_car/control/main_air
# 发动机引擎
#scoreboard players set res int 1
#execute if score target_power int matches 0 if score damp_v int matches 0 run scoreboard players set res int 0
#execute unless score target_power int matches 0 run function vve:vehicle/engine_v/main_greedy
execute unless score target_power int matches 0 as 0-0-0-0-0 run function vve:vehicle/engine_v/main_horizontal
# 运动同步
function ckr_vehicles:_sync_motion
function ckr_vehicles:green_car/_store

# 声音程序
function vve:sound/_get
execute at @s positioned ~ ~0.5 ~ as 0-0-0-0-0 run function ckr_vehicles:green_car/sound/main
function vve:sound/_store

# 获取速度L无穷范数
scoreboard players operation temp_max int = vx int
execute if score temp_max int matches ..-1 run scoreboard players operation temp_max int *= -1 int
scoreboard players operation temp_abs int = vy int
execute if score temp_abs int matches ..-1 run scoreboard players operation temp_abs int *= -1 int
scoreboard players operation temp_max int > temp_abs int
scoreboard players operation temp_abs int = vz int
execute if score temp_abs int matches ..-1 run scoreboard players operation temp_abs int *= -1 int
scoreboard players operation temp_max int > temp_abs int
# 伤害程序
scoreboard players set u int 0
scoreboard players set v int 0
scoreboard players set w int 9000
execute if score temp_max int matches 2500.. as 0-0-0-0-0 run function math:uvw/_topos
execute if score temp_max int matches 2500.. at 0-0-0-0-0 run function ckr_vehicles:green_car/main_damage

# 坐标安全
execute unless score y int matches -640000..5120000 run function ckr_vehicles:green_car/_del

# 恢复摩擦常量
scoreboard players operation vve_grab_friction int >< ckr_vehicles_green_car_f int
scoreboard players operation vve_grab_friction_tan int >< ckr_vehicles_green_car_ft int