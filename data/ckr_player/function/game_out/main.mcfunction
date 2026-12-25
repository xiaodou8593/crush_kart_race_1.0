#ckr_player:game_out/main
# 玩家胜利主程序
# ckr_player:game_out/_enter异步调用

scoreboard players remove @a[tag=ckr_player_game_out,scores={ckr_player_game_out=1..}] ckr_player_game_out 1
execute as @a[tag=ckr_player_game_out,scores={ckr_player_game_out=0}] run function ckr_player:game_out/over

# 继续循环
execute if entity @a[tag=ckr_player_game_out,limit=1] run schedule function ckr_player:game_out/main 10t replace