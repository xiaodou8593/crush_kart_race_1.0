#ckr_items:boost/init
# 初始化boost模块

data modify storage ckr_items:io trigger_func set value ""
data modify storage ckr_items:io buy_success_func set value ""

scoreboard objectives add price dummy
scoreboard objectives add unbuy dummy

function ckr_items:boost/_consts

function ckr_items:boost/_class

function ckr_items:boost/init_operation