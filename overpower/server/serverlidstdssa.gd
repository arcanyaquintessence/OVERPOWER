extends Panel

var servers:Array[Dictionary] = []

@onready var saves: GridContainer = $HBoxContainer/ScrollContainer/Saves
const SAVE_CARD = preload("res://overpower/server/save_card.tscn")

func _ready() -> void:
	load_servers()
	render_servers()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_servers()
		get_tree().quit()

func create_server()->void:
	servers.append({
		
	})
	
func save_servers()->void:
	var f = FileAccess.open("user://saves.servers", FileAccess.WRITE)
	for server in servers:
		var json_string = JSON.stringify(server)
		f.store_line(json_string)
	
func load_servers()->void:
	if not FileAccess.file_exists("user://saves.servers"):
		return
	var f = FileAccess.open("user://saves.servers", FileAccess.READ)
	while f.get_position() < f.get_length():
		var json = JSON.new()
		var json_string = f.get_line()
		var res = json.parse(json_string)
		if not res == OK:
			print("JSON Parse Error: ", json.get_error_message(), " in ", json_string, " at line ", json.get_error_line())
			continue

		var server = json.data
		servers.append(server)
	
func render_servers()->void:
	pass
