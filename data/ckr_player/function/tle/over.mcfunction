#ckr_player:tle/over
# ckr_player:tle/main调用

tag @s remove ckr_player_tle

# 清理载具
scoreboard players operation tempid int = @s ckr_vehicle_slot
execute as @e[tag=ckr_vehicle] if score @s vve_id = tempid int run function module_control:_call_method {path:"_del"}

# 成为旁观者
function vp_core:player_types/watcher/_be
gamemode spectator @s