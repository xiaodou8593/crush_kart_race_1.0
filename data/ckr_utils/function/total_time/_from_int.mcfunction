#ckr_utils:total_time/_from_int
# 整数转为比赛用时
# 输入<inp,int>

execute store result score seconds int run scoreboard players operation ticks int = inp int
scoreboard players operation ticks int %= 20 int
execute store result score minutes int run scoreboard players operation seconds int /= 20 int
scoreboard players operation seconds int %= 60 int
scoreboard players operation minutes int /= 60 int