#trigger_control:call_0_4
# trigger_control:tick调用

execute if score trigger_control_mod int matches 0 run return run function #trigger_control:slow_0
execute if score trigger_control_mod int matches 1 run return run function #trigger_control:slow_1
execute if score trigger_control_mod int matches 2 run return run function #trigger_control:slow_2
execute if score trigger_control_mod int matches 3 run return run function #trigger_control:slow_3
execute if score trigger_control_mod int matches 4 run return run function #trigger_control:slow_4