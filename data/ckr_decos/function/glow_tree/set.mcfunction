#ckr_decos:glow_tree/set
# ckr_decos:glow_tree/new调用

execute store result score @s x run data get storage ckr_decos:io input.coord[0] 10000
execute store result score @s y run data get storage ckr_decos:io input.coord[1] 10000
execute store result score @s z run data get storage ckr_decos:io input.coord[2] 10000
execute store result score @s tree_shape run data get storage ckr_decos:io input.shape
execute store result score @s rotation run data get storage ckr_decos:io input.rotation
