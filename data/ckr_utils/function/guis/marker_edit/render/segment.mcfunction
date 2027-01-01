#ckr_utils:guis/marker_edit/render/segment
# ckr_utils:guis/marker_edit/_render、_render_lines、render/group调用
# 草稿和已构建的线段都把两个端点的坐标存在 data.start 和 data.end

data modify entity 0-0-0-0-0 Pos set from entity @s data.start
execute positioned as 0-0-0-0-0 run function ckr_utils:guis/marker_edit/render/line
