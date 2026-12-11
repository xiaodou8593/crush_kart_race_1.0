#ckr_utils:total_time/_print
# 打印比赛用时
# 输入打印颜色storage ckr_utils:io input

function ckr_utils:total_time/_to_text
tellraw @a {"nbt":"result","storage":"ckr_utils:io","interpret":true}