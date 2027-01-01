#ckr_utils:constructors/fillbiome/_queue_as
# 将群系任务加入本局的清场阶段，范围与方块清场一致
# 传入 area_clear 实例为执行者，输入 storage ckr_utils:io fillbiome_input
# 保留调用方的 input 和 result，供开局函数继续检查装饰列表

data modify storage ckr_utils:io fillbiome_input.field_size set from entity @s data.field_size
data modify storage ckr_utils:io fillbiome_input.field_height set from entity @s data.field_height
data modify storage ckr_utils:io fillbiome_input.field_center set from entity @s data.field_center
execute positioned 0 0 0 summon marker run function ckr_utils:constructors/fillbiome/queue_as/set
