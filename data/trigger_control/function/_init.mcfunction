#trigger_control:_init
# 初始化自定义命令管理器

# 低频调度分数
scoreboard objectives add int dummy
scoreboard players set 10 int 10
scoreboard players set trigger_control_mod int 0

# 运行tick循环
schedule function trigger_control:tick 1t replace