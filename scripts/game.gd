extends Node3D

@onready var player = $ProtoController


func _physics_process(delta: float) -> void:
	get_tree(). call_group("enemies", "update_target_location", player.global_transform.origin)
	
<<<<<<< Updated upstream
=======
<<<<<<< HEAD
#func _on_save_button_pressed():
	#Saveload.save_data = myvalue
	
	Saveload._save()
=======
>>>>>>> 8327ea190892ab37e6ef502d5f11b6cda05d84c3
>>>>>>> Stashed changes
