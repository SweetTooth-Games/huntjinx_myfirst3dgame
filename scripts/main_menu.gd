class_name main_menu
extends Node3D

#####varibles##########
@onready var play: Button = $play
@onready var settings: Button = $settings
@onready var quit: Button = $quit

######Start game################
func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/controllsmenu.tscn")

######settings#################
func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/settingsmenu.tscn")

######Quit####################
func _on_quit_pressed() -> void:
	get_tree().quit()
