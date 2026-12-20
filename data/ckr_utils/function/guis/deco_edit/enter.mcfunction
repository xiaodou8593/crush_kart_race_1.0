#ckr_utils:guis/deco_edit/enter

scoreboard objectives add ckr_place_torch minecraft.used:minecraft.torch

function iframe:player_space/_get
execute unless data storage iframe:io player.deco_cnt run data modify storage iframe:io player.deco_cnt set value 0
function iframe:player_space/_store
execute unless data storage iframe:io player.cache_inv run function iframe:_inv
function ckr_utils:guis/deco_edit/items