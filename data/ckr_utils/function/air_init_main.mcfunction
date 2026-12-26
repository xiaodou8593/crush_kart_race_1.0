#ckr_utils:air_init_main
# ckr_utils:air_init调用

data modify storage math:io input set from storage ckr_utils:io air_init
function math:block_space/_proj
data modify storage math:io render_progress set from storage ckr_utils:io air_init.render_progress

# 检查区块是否已经加载
execute as @e[tag=math_marker,limit=1] unless function ckr_utils:air_init_check run return run schedule function ckr_utils:air_init_main 1t replace

execute as @e[tag=math_marker,limit=1] run function math:block_space/_render_async_main
execute if score res int matches 1 run return run data modify storage ckr_utils:io air_init.done set value 1b
execute as @e[tag=math_marker,limit=1] run function math:block_space/_render_async_main
execute if score res int matches 1 run return run data modify storage ckr_utils:io air_init.done set value 1b
execute as @e[tag=math_marker,limit=1] run function math:block_space/_render_async_main
execute if score res int matches 1 run return run data modify storage ckr_utils:io air_init.done set value 1b
data modify storage ckr_utils:io air_init.render_progress set from storage math:io render_progress

schedule function ckr_utils:air_init_main 1t replace