#ckr_player:trigger_tick
# 自定义trigger命令

execute as @a[scores={ckr_stats=1..}] run function ckr_player:trigger_stats/search
execute as @a[scores={ckr_stats_self=1..}] run function ckr_player:trigger_stats/self
execute as @a[scores={ckr_stats_next=1..}] run function ckr_player:trigger_stats/next
execute as @a[scores={ckr_stats_last=1..}] run function ckr_player:trigger_stats/last