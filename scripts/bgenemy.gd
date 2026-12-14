extends CharacterBody3D

@export var patrol_speed: float = 3.0
@export var chase_speed: float = 5.0
@export var turn_speed: float = 8.0
@export var restart_delay: float = 0.5

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
@onready var kill_zone: Area3D = $KillZone
@onready var player: Node3D = get_tree().current_scene.get_node_or_null("Player")

var chase: bool = false
var is_game_over: bool = false
var destinations: Array[Node] = []
var current_destination: Node = null


func _ready() -> void:
	if player == null:
		player = get_tree().get_first_node_in_group("player") as Node3D

	# Grab all Marker3D waypoints added to the "destinations" group
	destinations = get_tree().get_nodes_in_group("destinations")

	if kill_zone:
		kill_zone.body_entered.connect(_on_kill_zone_body_entered)

	# Wait one physics frame so the NavigationServer map is ready
	await get_tree().physics_frame
	pick_destination()


func set_chase(active: bool) -> void:
	if chase == active:
		return
	chase = active
	if not chase and not is_game_over:
		pick_destination()


func _is_player(body: Node3D) -> bool:
	if is_instance_valid(player):
		return body == player or player.is_ancestor_of(body)
	return body.is_in_group("player")


func _on_kill_zone_body_entered(body: Node3D) -> void:
	if is_game_over:
		return
	if _is_player(body):
		trigger_game_over()


func trigger_game_over() -> void:
	is_game_over = true
	chase = false
	velocity = Vector3.ZERO
	if restart_delay > 0.0:
		await get_tree().create_timer(restart_delay).timeout
	get_tree().reload_current_scene.call_deferred()


func pick_destination() -> void:
	if destinations.is_empty():
		return

	var candidates := destinations.duplicate()
	if current_destination != null and candidates.size() > 1:
		candidates.erase(current_destination)

	current_destination = candidates.pick_random()
	nav_agent.target_position = current_destination.global_position


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_game_over:
		move_and_slide()
		return

	var active_speed := chase_speed if chase else patrol_speed

	# Switch target to player if chasing, otherwise check if we arrived at random spot
	if chase and is_instance_valid(player):
		nav_agent.target_position = player.global_position
	elif nav_agent.is_navigation_finished():
		pick_destination()

	# Move toward the next path point
	if not nav_agent.is_navigation_finished():
		var next_point: Vector3 = nav_agent.get_next_path_position()
		var direction: Vector3 = (next_point - global_position).normalized()

		velocity.x = direction.x * active_speed
		velocity.z = direction.z * active_speed

		# Smoothly face movement direction
		if Vector2(velocity.x, velocity.z).length() > 0.1:
			var target_angle = atan2(-velocity.x, -velocity.z)
			rotation.y = lerp_angle(rotation.y, target_angle, turn_speed * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, active_speed)
		velocity.z = move_toward(velocity.z, 0.0, active_speed)

	move_and_slide()
