#ckr_utils:constructors/spawn_decos/set/biome
# ckr_utils:constructors/spawn_decos/set调用
# 只给新版荧光森林切换时间。其他赛道和经典版沿用开局时设置的时间

execute unless data storage ckr_utils:class fillbiome_plate run function ckr_utils:constructors/fillbiome/init
data modify storage ckr_utils:io fillbiome_input set from storage ckr_utils:class fillbiome_plate
execute if entity @s[tag=ckr_forest_decos] run time set 6000
execute if entity @s[tag=ckr_forest_decos] run data modify storage ckr_utils:io fillbiome_input.biome set value "ckr_decos:glowing_forest"
execute unless entity @s[tag=ckr_forest_decos] run data modify storage ckr_utils:io fillbiome_input.replace set value "ckr_decos:glowing_forest"
execute as @e[tag=vp_constructor,tag=area_clear,tag=!fillbiome,limit=1] run function ckr_utils:constructors/fillbiome/_queue_as
data remove storage ckr_utils:io fillbiome_input
