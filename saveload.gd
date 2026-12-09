extends Node

const FILE_PATH: String = "user://savefilename.json"

var save_data: Dictionary = {
	"myvalue": 0.0,
	"newdata": false
}

func _ready() -> void:
	_load() 

func _save():
	var file: FileAccess = FileAccess.open(FILE_PATH, FileAccess.WRITE)
	file.store_var(save_data.duplicate())
	file.close()
	

func _load():
	if FileAccess.file_exists(FILE_PATH):
		var file: FileAccess = FileAccess.open(FILE_PATH, FileAccess.READ) 
		var data: Dictionary = file.get_var()
		file.close() 
