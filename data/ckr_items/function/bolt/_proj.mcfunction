#ckr_items:bolt/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_items:io input

execute store result score price int run data get storage ckr_items:io input.price
execute store result score unbuy int run data get storage ckr_items:io input.unbuy
execute store result score use_cnt int run data get storage ckr_items:io input.use_cnt
data modify storage ckr_items:io main_func set from storage ckr_items:io input.main_func
data modify storage ckr_items:io buy_success_func set from storage ckr_items:io input.buy_success_func