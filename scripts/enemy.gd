extends CharacterBody3D

@export var navigation_agent_3d: NavigationAgent3D
var target: Node3D
var current_health = 20
var is_dead = false 
var speed = 3.0
func _ready() -> void:
	target = get_tree().get_first_node_in_group("Player")

func _physics_process(delta: float) -> void:
	navigation_agent_3d.target_position = target.global_position
	var current_location = global_position
	var next_location = navigation_agent_3d.get_next_path_position()
	var new_velocity = (next_location - current_location).normalized() * speed 
	
	velocity = new_velocity
	move_and_slide() 

func update_target_location(target_location) -> void:
	navigation_agent_3d.set_target_position(target_location)
	
func take_damage():
	current_health = 0
	die()

func die():
	get_tree().queue_free()
