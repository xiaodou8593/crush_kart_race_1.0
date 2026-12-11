#ckr_utils:total_time/_to_text
# 转换用时记录文本
# 输入打印颜色storage ckr_utils:io input
# 输出storage ckr_utils:io result

data modify storage ckr_utils:io result set value {"text":"用时: ","extra":[{"score":{"name":"minutes","objective":"int"}},{"text":"分"},{"score":{"name":"seconds","objective":"int"}},{"text":"秒"},{"score":{"name":"ticks","objective":"int"}},{"text":"刻"}]}
data modify storage ckr_utils:io result."color" set from storage ckr_utils:io input