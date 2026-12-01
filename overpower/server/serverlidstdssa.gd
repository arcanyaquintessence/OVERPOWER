extends Panel

var servers:Array[Dictionary] = []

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
	pass
