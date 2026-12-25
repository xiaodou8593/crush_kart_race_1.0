#ckr_game:_set_player
# 初始化一名ckr_game玩家
# 输入玩家为执行者

scoreboard players operation tempid int = @s ckr_vehicle_slot
execute as @e[tag=ckr_vehicle] if score @s vve_id = tempid int run tag @s add tmp

# 查询载具前缀
scoreboard players operation inp int = @e[tag=tmp,limit=1] module_id
function module_control:data/_query

# 玩家空间设置
function vp_core:player_space/_get
data modify storage vp_core:io result.death_func set value "ckr_game:death_func"
data modify storage vp_core:io result.respawn_func set value "ckr_game:respawn_func"
data modify storage vp_core:io result.vehicle_mhp set value 120
function ckr_game:set_vehicle_mhp with storage module_control:io result
data modify storage vp_core:io result.vehicle_hp set from storage vp_core:io result.vehicle_mhp
data modify storage vp_core:io result.ckr_coins set value 0
execute store result storage vp_core:io result.ckr_life_cnt int 1 run scoreboard players get ckr_life_cnt int
function vp_core:player_space/_store

# 骑乘自己的载具
tag @s add input
execute as @e[tag=tmp,limit=1] run function ckr_vehicles:_seat_on

tag @e[tag=tmp] remove tmp

# 获取bossbar并更新
function ckr_player:bossbar/_pull
tag @s add ckr_ui_update
function ckr_player:_update_ui