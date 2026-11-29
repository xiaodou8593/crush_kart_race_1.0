#ckr_player:cost_vehicle
# ckr_player:main_low调用

effect give @s minecraft:instant_health 1 5 true
execute if score @s ckr_invulnerable matches 1.. at @s run return run playsound minecraft:item.shield.block player @a ~ ~ ~ 1.0 1.3

execute store result score inp int run scoreboard players remove temp_cost int 20
scoreboard players operation inp int *= -1 int
function ckr_player:_cost_vehicle