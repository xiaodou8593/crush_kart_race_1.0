#ckr_utils:guis/marker_edit/_reset_selection
# 取消两点选择，清除准星高亮，保留路线草稿
# 传入编辑玩家为执行者

function ckr_utils:guis/marker_edit/unpend
tag @e[tag=ckr_route_pick] remove ckr_route_pick
function ckr_utils:guis/marker_edit/aim
