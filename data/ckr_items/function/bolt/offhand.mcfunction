#ckr_items:bolt/offhand
# ckr_items:bolt/main调用

execute if score temp_sel int matches 1 run item replace entity @s weapon.offhand with minecraft:arrow
execute if score temp_sel int matches 0 run item replace entity @s weapon.offhand with minecraft:air