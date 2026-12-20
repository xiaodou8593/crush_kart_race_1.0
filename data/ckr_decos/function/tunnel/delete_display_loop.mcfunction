#ckr_decos:tunnel/delete_display_loop
# ckr_decos:tunnel/_delete_display调用

function ckr_decos:tunnel/clear_layer

scoreboard players remove sloop int 1
execute if score sloop int matches 1.. positioned ^ ^ ^1.0 run function ckr_decos:tunnel/delete_display_loop