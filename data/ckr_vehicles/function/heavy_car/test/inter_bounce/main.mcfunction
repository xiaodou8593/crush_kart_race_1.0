#ckr_vehicles:heavy_car/test/inter_bounce/main

execute unless score test int matches -1 run return fail
scoreboard players set @s killtime 10

#tellraw @a "---"
#tellraw @a ["test_n: ", {"score":{"name":"test_n","objective":"int"}}]

#function ckr_vehicles:heavy_car/_get
#function ckr_vehicles:heavy_car/_model
#execute store result storage ckr_vehicles:io frame int 1 run scoreboard players get test_n int
#function ckr_vehicles:heavy_car/test/inter_bounce/store_frame with storage ckr_vehicles:io {}

execute as @e[tag=ckr_vehicles_heavy_car,tag=test] run function ckr_vehicles:heavy_car/main_c

scoreboard players add test_n int 1