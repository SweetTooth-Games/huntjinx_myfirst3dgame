extends Node3D

@onready var pause: Control = $pause
var paused = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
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


func _on_body_entered(body: Node3D):
	print("1 body entered")
	if body.is_in_group("Player"):
		var actionable = $actionable.get_overlapping_areas()
		
		for area in actionable:
			if $actionable.has_method("action"):
				body.set_physics_process(false)
				body.set_process_input(false)
				$actionable.action()
				return
				

func _quit_game():
	get_tree().quit()
