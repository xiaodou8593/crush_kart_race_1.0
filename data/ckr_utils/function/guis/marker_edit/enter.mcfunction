#ckr_utils:guis/marker_edit/enter
# iframe 进入路线编辑器时调用，以玩家为执行者

function iframe:player_space/_get
execute unless data storage iframe:io player.cache_inv run function iframe:_inv
function ckr_utils:guis/marker_edit/items

function ckr_utils:guis/marker_edit/_reset_selection

# 刚进入编辑器就画一次白线
scoreboard players set @s ckr_route_step 0
