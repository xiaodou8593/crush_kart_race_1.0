#ckr_utils:constructors/fillbiome/main/row
# ckr_utils:constructors/fillbiome/main/position调用
# 每个 48 格立方体分四片，避免超过 fillbiome 的方块上限
# 区块没加载完就下刻重试这一行。群系已经相同时仍可继续

execute unless loaded ~ ~ ~ run return fail
execute unless loaded ~47 ~ ~ run return fail
execute unless loaded ~ ~ ~47 run return fail
execute unless loaded ~47 ~ ~47 run return fail
$fillbiome ~ ~ ~ ~11 ~47 ~47 $(biome) replace $(replace)
$fillbiome ~12 ~ ~ ~23 ~47 ~47 $(biome) replace $(replace)
$fillbiome ~24 ~ ~ ~35 ~47 ~47 $(biome) replace $(replace)
$fillbiome ~36 ~ ~ ~47 ~47 ~47 $(biome) replace $(replace)
scoreboard players remove sloop int 1
execute if score sloop int matches 1.. positioned ~48 ~ ~ run function ckr_utils:constructors/fillbiome/main/row with storage ckr_utils:io fillbiome
