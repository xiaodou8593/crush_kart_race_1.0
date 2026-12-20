#ckr_decos:tunnel/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_decos:io input

execute store result score x int run data get storage ckr_decos:io input.coord[0] 10000
execute store result score y int run data get storage ckr_decos:io input.coord[1] 10000
execute store result score z int run data get storage ckr_decos:io input.coord[2] 10000
execute store result score rotation int run data get storage ckr_decos:io input.rotation
execute store result score l int run data get storage ckr_decos:io input.size[0] 10000