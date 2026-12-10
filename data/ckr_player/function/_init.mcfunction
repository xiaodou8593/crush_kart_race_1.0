#ckr_player:_init
# 初始化ckr_player包

# 胜利计时
scoreboard objectives add ckr_player_winning dummy

# 超时计时
scoreboard objectives add ckr_player_tle dummy

# 无敌计时
scoreboard objectives add ckr_invulnerable dummy

function ckr_player:bossbar/init
function ckr_player:race_result_list/init