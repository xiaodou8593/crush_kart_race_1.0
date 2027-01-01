#ckr_utils:constructors/fillbiome/main
# ckr_game:_build_async_main通过module_control调用
# 每刻沿 X 处理一行。field_index 先沿 Z 递增，再切换到上一层

function ckr_utils:constructors/fillbiome/_get
execute store result score stemp_side int run data get storage ckr_utils:io fillbiome.field_size
execute store result score stemp_total int run data get storage ckr_utils:io fillbiome.field_height
scoreboard players operation stemp_total int *= stemp_side int
execute store result score stemp_index int run data get storage ckr_utils:io fillbiome.field_index
execute if score stemp_index int >= stemp_total int run return run function ckr_utils:constructors/fillbiome/_del

scoreboard players operation sloop int = stemp_side int
execute as 0-0-0-0-0 run function ckr_utils:constructors/fillbiome/main/position
execute if score sloop int matches 1.. run return fail

execute store result storage ckr_utils:io fillbiome.field_index int 1 run scoreboard players add stemp_index int 1
execute if score stemp_index int >= stemp_total int run return run function ckr_utils:constructors/fillbiome/_del
scoreboard players operation vp_progress int = stemp_index int
scoreboard players operation vp_progress int *= 100 int
scoreboard players operation vp_progress int /= stemp_total int
scoreboard players operation vp_progress int > 1 int
function ckr_utils:constructors/fillbiome/_store
