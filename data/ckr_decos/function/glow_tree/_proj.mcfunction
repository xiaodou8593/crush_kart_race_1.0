#ckr_decos:glow_tree/_proj
# 将数据模板读入临时对象
# 输入 storage ckr_decos:io input

execute store result score x int run data get storage ckr_decos:io input.coord[0] 10000
execute store result score y int run data get storage ckr_decos:io input.coord[1] 10000
execute store result score z int run data get storage ckr_decos:io input.coord[2] 10000
execute store result score tree_shape int run data get storage ckr_decos:io input.shape
execute store result score rotation int run data get storage ckr_decos:io input.rotation
