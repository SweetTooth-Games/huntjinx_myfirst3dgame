extends Node3D

@onready var player = $ProtoController


func _physics_process(delta: float) -> void:
	get_tree(). call_group("enemies", "update_target_location", player.global_transform.origin)
	

func _on_save_pressed():
	Saveload._save()

func _on_load_pressed():
	Saveload._load()
