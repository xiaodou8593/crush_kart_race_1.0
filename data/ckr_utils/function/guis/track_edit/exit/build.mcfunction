#ckr_utils:guis/track_edit/exit/build
# ckr_utils:guis/track_edit/exit调用
# 构建失败就回到路线界面继续编辑

execute unless function ckr_utils:guis/marker_edit/_build run return run function ckr_utils:guis/track_edit/_enter_marker
tag @s add iframe_update
