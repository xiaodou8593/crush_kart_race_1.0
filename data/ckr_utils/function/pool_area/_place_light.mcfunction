#ckr_utils:pool_area/_place_light
# 随机放置光源方块
# 输入光源数量<inp,int>
# 输入光源方块id, storage ckr_utils:io input
# 输出刷怪池范围内的方块
# 传入世界实体为执行者

execute if score inp int matches ..0 run return fail
function ckr_utils:pool_area/_place_a_light
scoreboard players remove inp int 1
function ckr_utils:pool_area/_place_light
scoreboard players add inp int 1