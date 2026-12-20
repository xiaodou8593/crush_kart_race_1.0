#ckr_utils:constructors/spawn_water/center_rec_stone_loop
# ckr_utils:constructors/spawn_water/center_rec_stone调用

scoreboard players operation stemp_y int = loop int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players operation stemp_y int += y int
data modify entity @s Pos set from storage math:io xyz
execute at @s run function ckr_utils:constructors/spawn_water/center_rec_stone_macro with storage ckr_utils:io {}

scoreboard players add loop int 10000
#execute if score loop int <= h int run function ckr_utils:constructors/spawn_water/center_rec_stone_loop