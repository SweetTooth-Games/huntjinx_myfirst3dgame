extends Node3D

@onready var player = $ProtoController
@onready var pause: Control = $pause
var paused = false

func _physics_process(delta: float) -> void:
	get_tree(). call_group("enemies", "update_target_location", player.global_transform.origin)
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		pausemenu()
	

func pausemenu():
	if paused:
		pause.hide()
		Engine.time_scale = 1
	else:
		pause.show()
		Engine.time_scale = 0
	
	paused = !paused

func _on_save_pressed():
	Saveload._save()

func _on_load_pressed():
	Saveload._load()
	
