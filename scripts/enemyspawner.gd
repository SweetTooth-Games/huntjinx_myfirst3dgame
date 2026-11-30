extends Node3D

@onready var spawnertimer: Timer = $spawnertimer
const ENEMY = preload("uid://3sfgdt02sugs")



func _on_spawnertimer_timeout() -> void:
	var Newenemy = ENEMY.instantiate()
	
	get_parent().add_child(Newenemy)
	
	Newenemy.global_position = global_position
