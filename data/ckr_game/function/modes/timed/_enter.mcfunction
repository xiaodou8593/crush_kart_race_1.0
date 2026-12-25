#ckr_game:modes/timed/_enter
# 进入计时模式
# 输出<ckr_life_cnt,int>

scoreboard players set ckr_life_cnt int 2147483647

# 赛前简报：按赛道时限换算分、秒
scoreboard players operation inp int = ckr_max_time int
function ckr_utils:total_time/_from_int
tellraw @a[tag=vp_joiner] ["",{"text":"▶▶ ","color":"gold"},{"text":"CRUSH KART","color":"white","bold":true},{"text":"  /  ","color":"dark_gray"},{"text":"计时模式","color":"#55E6FF","bold":true}]
tellraw @a[tag=vp_joiner] ["",{"text":"┃ ","color":"#55E6FF"},{"text":"目标  ","color":"gray"},{"text":"在时限内跑完 ","color":"white"},{"score":{"name":"ckr_laps_total","objective":"int"},"color":"yellow","bold":true},{"text":" 圈","color":"yellow"}]
tellraw @a[tag=vp_joiner] ["",{"text":"┃ ","color":"#55E6FF"},{"text":"时限  ","color":"gray"},{"score":{"name":"minutes","objective":"int"},"color":"#55E6FF","bold":true},{"text":" 分 ","color":"#55E6FF"},{"score":{"name":"seconds","objective":"int"},"color":"#55E6FF","bold":true},{"text":" 秒","color":"#55E6FF"}]
tellraw @a[tag=vp_joiner] ["",{"text":"┃ ","color":"#55E6FF"},{"text":"生命  ","color":"gray"},{"text":"无限复活","color":"#55E6FF","bold":true},{"text":"，爆车后计时不停！","color":"white"}]
