extends Node3D

@onready var hide_point: Marker3D = $"hide point"
@onready var exit_point: Marker3D = $"exit point"

func toggle_hide(player: CharacterBody3D):
	player.is_hiding = !player.is_hiding
	player.collision_shape.disabled = player.is_hiding
	
	if player.is_hiding:
		player.global_transform = hide_point.global_transform
	else:
		player.global_transform = exit_point.global_transform
