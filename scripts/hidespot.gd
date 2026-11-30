extends Node3D

@onready var hide_point: Marker3D = $hidepoint
@onready var exit_point: Marker3D = $exitpoint
@onready var interact_zone: Area3D = $interactzone

func _get_hide_transform():
	return hide_point.global_transform
	

func _get_exit_transform():
	return exit_point.global_transform
