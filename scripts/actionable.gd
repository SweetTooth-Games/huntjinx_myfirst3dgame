extends Area3D

@export var dialogue_resource : DialogueResource
@export var dialogue_start : String = "start"


func action():
	DialogueManager.show_dialogue_balloon(dialogue_resource, dialogue_start)

func _on_dialogue_ended():
	get_tree().quit()
