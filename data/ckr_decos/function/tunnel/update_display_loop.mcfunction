#ckr_decos:tunnel/update_display_loop
# ckr_decos:tunnel/_update_display调用

execute if score stemp_mod int matches 0 run function ckr_decos:tunnel/build_layer_z
execute if score stemp_mod int matches 1 run function ckr_decos:tunnel/build_layer_x

scoreboard players remove sloop int 1
execute if score sloop int matches 1.. positioned ^ ^ ^1.0 run function ckr_decos:tunnel/update_display_loop