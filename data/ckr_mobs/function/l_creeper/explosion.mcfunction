#ckr_mobs:l_creeper/explosion
# ckr_mobs:l_creeper/set_explosion_event异步调用

scoreboard players set inp int 20
execute at @s as @a[tag=vp_gamer,distance=..9] at @s run summon lightning_bolt
execute at @s as @a[tag=vp_gamer,distance=..9] run function ckr_player:_cost_vehicle