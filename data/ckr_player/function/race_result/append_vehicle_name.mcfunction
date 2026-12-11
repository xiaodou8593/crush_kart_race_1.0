#ckr_player:race_result/append_vehicle_name
# ckr_player:race_result/_to_text调用

$data modify storage ckr_player:io result."extra" append from storage ckr_vehicles:io vehicle_name_table.$(vehicle_prefix)