#ckr_player:race_result_list/sort_cmp
# ckr_player:race_result_list/_sort调用

execute store result score sstemp0 int run data get storage math:io cmp.a.total_ticks
execute store result score sstemp1 int run data get storage math:io cmp.b.total_ticks
execute store result score sres int if score sstemp0 int <= sstemp1 int