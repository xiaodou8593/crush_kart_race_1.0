#ckr_utils:guis/track_edit/check_editor
# ckr_utils:_save_track、ckr_utils:_load_track调用
# 检查执行者是否正在使用赛道主界面或路线界面

execute unless entity @s[tag=iframe_player,scores={iframe_id=0..}] run tellraw @s "请先打开赛道编辑器"
execute unless entity @s[tag=iframe_player,scores={iframe_id=0..}] run return fail

data remove storage iframe:io player.gui_using
function iframe:player_space/_get
execute if data storage iframe:io player{gui_using:"ckr_utils:guis/track_edit"} run return 1
execute if data storage iframe:io player{gui_using:"ckr_utils:guis/marker_edit"} run return 1
tellraw @s "请先回到赛道主界面或路线界面"
return fail
