#ckr_game:modes/survival/_enter
# 进入生存模式
# 输出<ckr_life_cnt,int>
# 输出<ckr_max_time,int>

scoreboard players set ckr_life_cnt int 3
scoreboard players set ckr_max_time int 2147483647

# 赛前简报：此时参赛玩家仍为 vp_joiner
tellraw @a[tag=vp_joiner] ["",{"text":"▶▶ ","color":"gold"},{"text":"CRUSH KART","color":"white","bold":true},{"text":"  /  ","color":"dark_gray"},{"text":"生存模式","color":"#FF7066","bold":true}]
tellraw @a[tag=vp_joiner] ["",{"text":"┃ ","color":"#FF7066"},{"text":"目标  ","color":"gray"},{"text":"跑完 ","color":"white"},{"score":{"name":"ckr_laps_total","objective":"int"},"color":"yellow","bold":true},{"text":" 圈","color":"yellow"},{"text":"，不限时","color":"white"}]
tellraw @a[tag=vp_joiner] ["",{"text":"┃ ","color":"#FF7066"},{"text":"生命  ","color":"gray"},{"text":"♥ × ","color":"#FF7066"},{"score":{"name":"ckr_life_cnt","objective":"int"},"color":"#FF7066","bold":true},{"text":"  每次爆车扣 1 条命","color":"white"}]
tellraw @a[tag=vp_joiner] ["",{"text":"┃ ","color":"#FF7066"},{"text":"淘汰  ","color":"gray"},{"text":"生命耗尽，","color":"white"},{"text":"立即出局！","color":"#FF7066","bold":true}]
