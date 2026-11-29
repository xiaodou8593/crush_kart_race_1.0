#ckr_items:boost/_model
# 使用临时对象构建数据模板
# 输出数据模板storage ckr_items:io result

data modify storage ckr_items:io result set value {price:0, unbuy:0, trigger_func:"", buy_success_func:""}

execute store result storage ckr_items:io result.price int 1 run scoreboard players get price int
execute store result storage ckr_items:io result.unbuy int 1 run scoreboard players get unbuy int
data modify storage ckr_items:io result.trigger_func set from storage ckr_items:io trigger_func
data modify storage ckr_items:io result.buy_success_func set from storage ckr_items:io buy_success_func