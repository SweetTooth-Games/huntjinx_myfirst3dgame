extends Area3D

@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		anim_player.play("close")
		await anim_player.animation_finished
		get_tree().change_scene_to_file("res://scene/levelone.tscn")
		anim_player.play("open")
