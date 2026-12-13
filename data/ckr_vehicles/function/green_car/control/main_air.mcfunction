#ckr_vehicles:green_car/control/main_air
# ckr_vehicles:green_car/main_c调用

# 爆炸状态不可操控
execute if entity @s[tag=ckr_vehicle_exploding] run function vve:vehicle/_input_zero

scoreboard players set inp int 0
execute if score input_w int matches 0 if score input_s int matches 0 run scoreboard players set target_power int 0

scoreboard players set inp int 800
execute if score input_a int matches 1 if score input_d int matches 0 as 0-0-0-0-0 if score grab_layer_response int matches 2.. run function vve:vehicle/_set_roll
scoreboard players set inp int -800
execute if score input_a int matches 0 if score input_d int matches 1 as 0-0-0-0-0 if score grab_layer_response int matches 2.. run function vve:vehicle/_set_roll
scoreboard players set inp int 0
execute if score input_a int matches 0 if score input_d int matches 0 as 0-0-0-0-0 if score grab_layer_response int matches 2.. run function vve:vehicle/_set_roll

scoreboard players set stemp_k int 28000
scoreboard players operation r int = rotation_r int
scoreboard players set sign int 1
execute if score shift_cnt int matches 1 if score shift_cnt_front int matches 1 if score input_a int matches 1 if score input_d int matches 0 as 0-0-0-0-0 run function vve:vehicle/_set_rotation_fixed
scoreboard players operation sign int *= -1 int
execute if score shift_cnt int matches 1 if score shift_cnt_front int matches 1 if score input_d int matches 1 if score input_a int matches 0 as 0-0-0-0-0 run function vve:vehicle/_set_rotation_fixed

# 同步轮胎状态
scoreboard players set temp_state int 0
execute if score input_a int matches 1 run scoreboard players set temp_state int 8
execute if score input_d int matches 1 run scoreboard players set temp_state int 24
execute if score input_s int matches 1 run scoreboard players add temp_state int 8
execute if score input_w int matches 1 run scoreboard players add wheel_state int 1
execute if score input_s int matches 1 run scoreboard players remove wheel_state int 1
scoreboard players operation wheel_state int %= 8 int
scoreboard players operation wheel_state int += temp_state int
execute unless score wheel_state int = @s wheel_state store result entity @s item.components."minecraft:custom_model_data".floats[0] float 1 run scoreboard players get wheel_state int

# 打开滑翔伞
execute if entity @s[tag=ckr_gliding] if score input_ctrl int matches 1 on passengers if entity @s[type=minecraft:item_display] run return run function ckr_gliders:glassier/_del
execute if score input_space int matches 0 run return fail
execute if entity @s[tag=ckr_gliding] run return fail
data modify storage ckr_gliders:io input set from storage ckr_gliders:class glassier_plate
execute at @s run function ckr_gliders:glassier/_new
ride @e[tag=result,limit=1] mount @s
tag @s add ckr_gliding