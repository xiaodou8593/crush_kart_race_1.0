#ckr_decos:track_1/_next
# 把荧光森林选为下一局赛道
# 传入操作玩家为执行者，赛道尚未初始化时向玩家提示

execute unless data storage ckr_game:io list_tracks[{id:"glowing_forest"}] run return run tellraw @s "请先初始化比赛"
function ckr_decos:track_1/next
data remove storage ckr_decos:io temp_track_id
tellraw @s "下一局为荧光森林"
