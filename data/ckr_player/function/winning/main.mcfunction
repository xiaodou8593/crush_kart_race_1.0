#ckr_player:winning/main
# 玩家胜利主程序
# ckr_player:winning/_enter异步调用

scoreboard players remove @a[tag=ckr_player_winning,scores={ckr_player_winning=1..}] ckr_player_winning 1
execute as @a[tag=ckr_player_winning] run function ckr_player:winning/main_slow
execute as @a[tag=ckr_player_winning,scores={ckr_player_winning=0}] run function ckr_player:winning/over

# 继续循环
execute if entity @a[tag=ckr_player_winning,limit=1] run schedule function ckr_player:winning/main 10t replace