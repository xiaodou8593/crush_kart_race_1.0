#ckr_game:_build_async_main
# 游戏实例的构造主程序
# ckr_game:_build_async_start异步调用
# 占用temp{<temp_cnt,int>}

# 循环调用
execute if data storage vp_core:io {game_state:"prepare done"} run return run data modify storage vp_core:io game_state set value "prepared"
schedule function ckr_game:_build_async_main 1t replace

# 临时对象入栈
function ckr_game:_push

# 调用构造器
execute as @e[tag=vp_constructor,tag=running] run function module_control:_call_method {path:"main"}
execute as @e[tag=vp_constructor,tag=running,tag=speed_2x] run function module_control:_call_method {path:"main"}
execute as @e[tag=vp_constructor,tag=running,tag=speed_4x] run function module_control:_call_method {path:"main"}
execute as @e[tag=vp_constructor,tag=running,tag=speed_4x] run function module_control:_call_method {path:"main"}
# 临时对象出栈
function ckr_game:_pop
# 构造器是否还在运行
execute store result score temp_cnt int if entity @e[tag=vp_constructor,tag=running]
execute if score temp_cnt int matches 1.. run return fail
# 构造器时序
execute as @e[tag=vp_constructor,tag=chunk_loader] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=area_clear] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=spawn_water] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=spawn_decos] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=spawn_planes] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=spawn_slopes] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=spawn_strips] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=spawn_walls] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=spawn_pools] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=spawn_vehicles] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=iter_vehicles] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=vehicle_setup] run return run tag @s add running
execute as @e[tag=vp_constructor,tag=player_setup] run return run tag @s add running
# 删除装饰实例实体
kill @e[tag=ckr_deco]
# 刷怪区铺设光源方块
scoreboard players set inp int 5
data modify storage ckr_utils:io input set value "minecraft:light"
execute as @e[tag=ckr_utils_pool_area,tag=vp_instance] run function ckr_utils:pool_area/_place_light_as
# 删除垃圾掉落物
kill @e[type=minecraft:item,tag=]
# 构造完成
data modify storage vp_core:io game_state set value "prepare done"