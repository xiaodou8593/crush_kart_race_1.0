#ckr_player:tle/main
# 玩家胜利主程序
# ckr_player:tle/_enter异步调用

scoreboard players remove @a[tag=ckr_player_tle,scores={ckr_player_tle=1..}] ckr_player_tle 1
execute as @a[tag=ckr_player_tle,scores={ckr_player_tle=0}] run function ckr_player:tle/over

# 继续循环
execute if entity @a[tag=ckr_player_tle,limit=1] run schedule function ckr_player:tle/main 10t replace