#ckr_items:heal/_trigger
# 触发效果函数
# 输入storage ckr_items:io this_item
# 传入玩家为执行者

function vp_core:player_space/_get
execute store result score temp_hp int run data get storage vp_core:io result.vehicle_hp
execute store result score temp_mhp int run data get storage vp_core:io result.vehicle_mhp
execute if score temp_hp int >= temp_mhp int run return fail

# 回满生命值
data modify storage vp_core:io result.vehicle_hp set from storage vp_core:io result.vehicle_mhp
function vp_core:player_space/_store
tag @s add ckr_ui_update

scoreboard players set update_gui int 1

execute at @s run playsound minecraft:entity.generic.eat player @a ~ ~ ~ 1.0 1.3

data modify storage ckr_items:io this_item.unbuy set value 1b
data modify storage ckr_items:io this_item.id set value "minecraft:magenta_stained_glass_pane"
data modify storage ckr_items:io this_item.components."minecraft:custom_name" set value [{"text":"瞬间治疗","color":"red","bold":true},{"text":" - 50金币","color":"gold"}]