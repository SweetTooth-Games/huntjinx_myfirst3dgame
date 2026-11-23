extends Control

#######volume###########
func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(0, linear_to_db(value))

####screenmode##########
func _on_screenmode_item_selected(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		1:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)


########back############
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_menu.tscn")
