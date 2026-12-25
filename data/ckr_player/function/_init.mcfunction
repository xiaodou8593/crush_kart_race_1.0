#ckr_player:_init
# 初始化ckr_player包

# 排行榜查看命令
scoreboard objectives add ckr_stats trigger
scoreboard objectives add ckr_stats_self trigger
scoreboard objectives add ckr_stats_next trigger
scoreboard objectives add ckr_stats_last trigger
scoreboard objectives add ckr_stats_index dummy

# 胜利计时
scoreboard objectives add ckr_player_winning dummy
# 超时计时
scoreboard objectives add ckr_player_tle dummy
# 被淘汰计时
scoreboard objectives add ckr_player_game_out dummy

# 无敌计时
scoreboard objectives add ckr_invulnerable dummy

function ckr_player:bossbar/init
function ckr_player:race_result_list/init
function ckr_player:race_result_table/init