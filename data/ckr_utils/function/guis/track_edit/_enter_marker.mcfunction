#ckr_utils:guis/track_edit/_enter_marker
# 打开路线编辑器，执行者为玩家

# 从赛道主界面进入时，记下返回目标
execute if entity @s[tag=iframe_player] run function iframe:player_space/_get
execute if entity @s[tag=iframe_player] if data storage iframe:io player{gui_using:"ckr_utils:guis/track_edit"} run function iframe:gui_stack/_push

data modify storage iframe:io input set value "ckr_utils:guis/marker_edit"
function iframe:_enter
