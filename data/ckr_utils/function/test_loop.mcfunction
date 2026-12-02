#ckr_utils:test_loop
# ckr_utils:test调用

execute store result score res int run data get storage ckr_game:io list_tracks[0].deco_plates[0].coord[1] 10000
execute store result storage ckr_game:io list_tracks[0].deco_plates[0].coord[1] double 0.0001 run scoreboard players operation res int > 1 int

data modify storage ckr_game:io list_tracks[0].deco_plates append from storage ckr_game:io list_tracks[0].deco_plates[0]
data remove storage ckr_game:io list_tracks[0].deco_plates[0]

scoreboard players remove loop int 1
execute if score loop int matches 1.. run function ckr_utils:test_loop