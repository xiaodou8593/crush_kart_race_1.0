#ckr_decos:tunnel/set
# ckr_decos:tunnel/_new调用

execute store result score @s x run data get storage ckr_decos:io input.coord[0] 10000
execute store result score @s y run data get storage ckr_decos:io input.coord[1] 10000
execute store result score @s z run data get storage ckr_decos:io input.coord[2] 10000
execute store result score @s rotation run data get storage ckr_decos:io input.rotation
execute store result score @s l run data get storage ckr_decos:io input.size[0] 10000