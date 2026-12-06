#ckr_utils:total_time/_print
# 打印比赛用时
# 输入打印颜色storage ckr_utils:io input

data modify storage ckr_utils:io temp set value {"text":"用时: ","extra":[{"score":{"name":"minutes","objective":"int"}},{"text":"分"},{"score":{"name":"seconds","objective":"int"}},{"text":"秒"},{"score":{"name":"ticks","objective":"int"}},{"text":"刻"}]}
data modify storage ckr_utils:io temp."color" set from storage ckr_utils:io input
tellraw @a {"nbt":"temp","storage":"ckr_utils:io","interpret":true}