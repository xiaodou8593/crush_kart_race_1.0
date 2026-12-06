#ckr_player:winning/over
# ckr_player:winning/main调用

# 奖励绿宝石
scoreboard players operation inp int = ckr_emerald_reward int
tellraw @a ["",{"text":"emerald: ","color":"dark_green","bold":true},{"text":"+","color":"gray"},{"score":{"name":"inp","objective":"int"},"color":"gray"}]
function vp_core:emerald/_add

# 绿宝石减少
scoreboard players remove ckr_emerald_reward int 1
scoreboard players operation ckr_emerald_reward int > 5 int

tag @s remove ckr_player_winning

# 清理载具
scoreboard players operation tempid int = @s ckr_vehicle_slot
execute as @e[tag=ckr_vehicle] if score @s vve_id = tempid int run function module_control:_call_method {path:"_del"}

# 成为旁观者
function vp_core:player_types/watcher/_be
gamemode spectator @s