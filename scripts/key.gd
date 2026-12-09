extends Area3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var exit_wall: CSGBox3D = $"../second floor/innerlabrinth/exit wall"
@onready var cutsceneplayer: AnimationPlayer = $"../cutsceneplayer"
@onready var cutscene: Camera3D = $"../cutscene"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	animation_player.play("idle")
	




func _on_body_entered(body: Node3D) -> void:
	cutsceneplayer.play("delete wall")
	exit_wall.queue_free()
	queue_free()
