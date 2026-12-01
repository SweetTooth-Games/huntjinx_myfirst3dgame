extends Node3D

@onready var hidemarker: Marker3D = $hidemarker
@onready var exitmarker: Marker3D = $exitmarker
@onready var interactionzone: Area3D = $door/interactionzone

var player_in_range: CharacterBody3D = null


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interactionzone.body_entered.connect(_on_body_entered)
	interactionzone.body_exited.connect(_on_body_exited)



func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		player_in_range = body
	


func _on_body_exited(body: Node3D) -> void:
	if body == player_in_range:
		player_in_range = null

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and player_in_range:
		if player_in_range.is_transitioning:
			return
	
	if not player_in_range.is_hidden:
		player_in_range.enter_hiding(hidemarker, exitmarker)
	else :
		player_in_range.exit_hiding()
