#ckr_player:_cost_vehicle
# 伤害玩家当前载具
# 输入伤害量<inp,int>
# 传入玩家为执行者

execute if score @s ckr_invulnerable matches 1.. at @s run return run playsound minecraft:item.shield.block player @a ~ ~ ~ 1.0 1.3

function vp_core:player_space/_get
execute store result score temp_hp int run data get storage vp_core:io result.vehicle_hp
execute store result storage vp_core:io result.vehicle_hp int 1 run scoreboard players operation temp_hp int -= inp int
function vp_core:player_space/_store

execute if score temp_hp int matches ..0 run function ckr_player:explode_vehicle

tag @s add ckr_ui_update