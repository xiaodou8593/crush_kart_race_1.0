#ckr_utils:constructors/fillbiome/_store
# 把临时对象的群系构造进度写回执行者
# 传入fillbiome实例为执行者

scoreboard players operation @s vp_progress = vp_progress int
data modify entity @s data set from storage ckr_utils:io fillbiome
