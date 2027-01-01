#ckr_utils:constructors/fillbiome/_get
# 把执行者的群系构造进度读入临时对象
# 传入fillbiome实例为执行者

scoreboard players operation vp_progress int = @s vp_progress
data modify storage ckr_utils:io fillbiome set from entity @s data
