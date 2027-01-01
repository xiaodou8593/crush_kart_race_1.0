#ckr_utils:guis/track_edit/_pop_marker
# 返回赛道主界面并保留已构建的路线，执行者为玩家

function ckr_utils:guis/marker_edit/_reset_selection
function iframe:player_space/_get
execute if data storage iframe:io player.gui_stack[-1] run return run function iframe:gui_stack/_pop

# 用命令直接进入路线编辑器时，没有记录返回目标
data modify storage iframe:io input set value "ckr_utils:guis/track_edit"
function iframe:_enter
