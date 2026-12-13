extends Control

@onready var play: Button = $Panel/play
@onready var quit: Button = $Panel/quit

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	get_tree().paused = false
	

func _on_play_pressed():
	get_tree().paused = false
	


func _on_quit_pressed() -> void:
	get_tree().quit(0)
