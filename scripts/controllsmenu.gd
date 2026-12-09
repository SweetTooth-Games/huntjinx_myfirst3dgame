extends Control

####VAR#####
@onready var play: Button = $Panel/play



func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/game.tscn")
