#ckr_vehicles:exploding/set_player
# ckr_vehicles:exploding/main调用

tellraw @a [{"selector":"@s"},{"text":"的载具爆炸了"}]
effect clear @s minecraft:regeneration

function vp_core:player_space/_get
execute store result score temp_cnt int run data get storage vp_core:io result.ckr_life_cnt
execute store result storage vp_core:io result.ckr_life_cnt int 1 run scoreboard players remove temp_cnt int 1
function vp_core:player_space/_store

execute if score temp_cnt int matches ..0 run function ckr_player:game_out/_enter