extends Panel

var servers:Array[Dictionary] = []

<<<<<<< HEAD
@onready var saves: GridContainer = $HBoxContainer/ScrollContainer/Saves
const SAVE_CARD = preload("res://overpower/server/save_card.tscn")

func _ready() -> void:
	load_servers()
	render_servers()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_servers()
		get_tree().quit()

=======
>>>>>>> 675212501f11773d5c20d71c4898aa466b739fec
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
<<<<<<< HEAD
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
=======
	while save_file.get_position() < save_file.get_length():
		var json_string = save_file.get_line()

		# Creates the helper class to interact with JSON.
		var json = JSON.new()

		# Check if there is any error while parsing the JSON string, skip in case of failure.
		var parse_result = json.parse(json_string)
		if not parse_result == OK:
			print("JSON Parse Error: ", json.get_error_message(), " in ", json_string, " at line ", json.get_error_line())
			continue

		# Get the data from the JSON object.
		var node_data = json.data

		# Firstly, we need to create the object and add it to the tree and set its position.
		var new_object = load(node_data["filename"]).instantiate()
		get_node(node_data["parent"]).add_child(new_object)
		new_object.position = Vector2(node_data["pos_x"], node_data["pos_y"])
		
func render_server()->void:
>>>>>>> 675212501f11773d5c20d71c4898aa466b739fec
	pass
