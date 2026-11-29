#ckr_player:_invulnerable_async_main

scoreboard players remove @a[scores={ckr_invulnerable=1..}] ckr_invulnerable 1
execute if entity @a[scores={ckr_invulnerable=1..}] run schedule function ckr_player:_invulnerable_async_main 10t replace