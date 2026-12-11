#ckr_player:race_result/_print
# 打印游戏记录文本
# 占用ckr_utils:total_time{...}
# 输出storage ckr_player:io result

function ckr_player:race_result/_to_text
tellraw @a {"nbt":"result","storage":"ckr_player:io","interpret":true}