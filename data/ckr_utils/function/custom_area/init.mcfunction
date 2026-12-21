#ckr_utils:custom_area/init
# 初始化custom_area模块

data modify storage ckr_utils:io run_func set value ""

scoreboard objectives add chunk_x_min dummy
scoreboard objectives add chunk_z_min dummy
scoreboard objectives add chunk_x_max dummy
scoreboard objectives add chunk_z_max dummy
scoreboard objectives add d dummy
scoreboard objectives add h dummy
scoreboard objectives add l dummy

function ckr_utils:custom_area/_consts

function ckr_utils:custom_area/_class

function ckr_utils:custom_area/init_operation