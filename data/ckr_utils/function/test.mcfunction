#ckr_utils:test
# 临时测试

execute store result score loop int run data get storage ckr_game:io list_tracks[0].deco_plates
execute if score loop int matches 1.. run function ckr_utils:test_loop