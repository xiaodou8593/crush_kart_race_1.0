#ckr_items:shield/init
# 初始化shield模块

data modify storage ckr_items:io main_func set value ""
data modify storage ckr_items:io buy_success_func set value ""

scoreboard objectives add price dummy
scoreboard objectives add unbuy dummy

function ckr_items:shield/_consts

function ckr_items:shield/_class

function ckr_items:shield/init_operation