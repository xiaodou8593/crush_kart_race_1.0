#ckr_vehicles:cherry_health
# ckr_vehicles:_cherry_health调用

scoreboard players set res int 0
execute if block ~ ~ ~ minecraft:cherry_leaves run scoreboard players set res int 1
execute if block ~ ~1 ~ minecraft:cherry_leaves run scoreboard players set res int 1
execute if block ~ ~2 ~ minecraft:cherry_leaves run scoreboard players set res int 1
execute if score res int matches 0 run return run execute on vehicle on vehicle run tag @s remove ckr_utils_custom_area_info

function vp_core:player_space/_get
execute store result score temp_hp int run data get storage vp_core:io result.vehicle_hp
execute store result score temp_mhp int run data get storage vp_core:io result.vehicle_mhp
scoreboard players add temp_hp int 10
execute store result storage vp_core:io result.vehicle_hp int 1 run scoreboard players operation temp_hp int < temp_mhp int
function vp_core:player_space/_store
tag @s add ckr_ui_update

playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 1.0 2.0
execute anchored eyes run particle minecraft:cherry_leaves ^ ^ ^ 0.5 0.5 0.5 0.1 18 force @a[distance=..32]
title @s actionbar {"text":"樱花修复了载具10点生命值","color":"light_purple"}