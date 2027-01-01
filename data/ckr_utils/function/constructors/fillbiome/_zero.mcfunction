#ckr_utils:constructors/fillbiome/_zero
# 重置群系构造器的临时对象

scoreboard players set vp_progress int 0
data modify storage ckr_utils:io fillbiome set value {field_size:0,field_height:0,field_center:[0.0d,0.0d,0.0d],field_index:0,biome:"minecraft:the_void",replace:"minecraft:the_void"}
