#trigger_control:tick
# trigger_control:_init异步调用

# 低频调度检测函数
execute if score trigger_control_mod int matches 0..4 run function trigger_control:call_0_4
execute if score trigger_control_mod int matches 5..9 run function trigger_control:call_5_9
scoreboard players add trigger_control_mod int 1
scoreboard players operation trigger_control_mod int %= 10 int

schedule function trigger_control:tick 1t replace