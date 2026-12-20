#ckr_utils:guis/deco_edit/place_tunnel
# ckr_utils:guis/deco_edit/main调用

kill @e[type=minecraft:shulker,tag=]
tag @e[type=minecraft:shulker,tag=ckr_tunnel_point] remove ckr_tunnel_point
# 读入数据
function ckr_decos:tunnel/_shulker_to

# 生成实例
function ckr_decos:tunnel/_model
data modify storage ckr_decos:io input set from storage ckr_decos:io result
function ckr_decos:tunnel/_new
execute as @e[tag=result,limit=1] run function ckr_decos:tunnel/_update_display_as

# 计数器+1
function iframe:player_space/_get
execute store result score temp_cnt int run data get storage iframe:io player.deco_cnt
execute store result score @e[tag=result,limit=1] int store result storage iframe:io player.deco_cnt int 1 run scoreboard players add temp_cnt int 1
function iframe:player_space/_store