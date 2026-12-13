#ckr_vehicles:heavy_car/main_damage
# ckr_vehicles:heavy_car/main_c调用

scoreboard players set inp int 50

data modify storage ckr_mobs:io input_uuid set from entity @s UUID
execute positioned ~-0.7 ~-0.7 ~-0.7 as @e[dx=1,dy=1,dz=1,tag=ckr_mobs] \
	positioned ~-0.6 ~-0.6 ~-0.6 if entity @s[dx=1,dy=1,dz=1] \
	run function ckr_mobs:generic/_damage_as