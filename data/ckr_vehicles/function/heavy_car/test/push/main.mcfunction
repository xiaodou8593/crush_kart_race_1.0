#ckr_vehicles:heavy_car/test/push/main

execute unless score test int matches -1 run return fail
scoreboard players set @s killtime 10

#tellraw @a "---"
#tellraw @a ["test_n: ", {"score":{"name":"test_n","objective":"int"}}]

#function ckr_vehicles:heavy_car/_get
#function ckr_vehicles:heavy_car/_model
#execute store result storage ckr_vehicles:io frame int 1 run scoreboard players get test_n int
#function ckr_vehicles:heavy_car/test/push/store_frame with storage ckr_vehicles:io {}

function ckr_vehicles:heavy_car/main_c
scoreboard players set inp int 7500
execute if score test_n int matches 60..72 at @s positioned ~-1 ~0.5 ~ rotated -90.0 0.0 run function ckr_vehicles:heavy_car/_poke_here_i_as
execute as 0-0-0-0-0 run function vve:impulse/_render

scoreboard players add test_n int 1