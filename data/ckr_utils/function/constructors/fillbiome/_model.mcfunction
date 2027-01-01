#ckr_utils:constructors/fillbiome/_model
# 把临时对象写成数据模板
# 输出storage ckr_utils:io result

data modify storage ckr_utils:io result set from storage ckr_utils:io fillbiome
execute store result storage ckr_utils:io result.vp_progress int 1 run scoreboard players get vp_progress int
