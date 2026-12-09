class_name main_menu
extends Node3D

#####varibles##########
@onready var play: Button = $play
@onready var load: Button = $"load game"
@onready var settings: Button = $settings
@onready var quit: Button = $quit

######Start game################
func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/controllsmenu.tscn")

#######load save###############
func _on_load_game_pressed() -> void:
	Saveload._load()
	Saveload.save_data.myvalue 

######settings#################
func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/settingsmenu.tscn")

######Quit####################
func _on_quit_pressed() -> void:
	get_tree().quit()
