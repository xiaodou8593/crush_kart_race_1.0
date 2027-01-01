#ckr_decos:track_1/_classic
# 下一局荧光森林使用原版玻璃路面和赛道里的装饰，之后恢复新版
# 传入操作玩家为执行者，开局前调用

execute unless data storage ckr_game:io list_tracks[{id:"glowing_forest"}] run return run tellraw @s "请先初始化比赛"
function ckr_decos:track_1/_next
data modify storage ckr_decos:io track_1_classic set value 1b
tellraw @s "本局使用经典版荧光森林"
