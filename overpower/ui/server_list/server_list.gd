extends Panel

const SERVER_CARD = preload("res://overpower/ui/server_list/server_card.tscn")

@onready var server_grid: GridContainer = $HBoxContainer/ScrollContainer/ServerGrid

var servers:Array[Dictionary] = []

func _ready() -> void:
	load_servers()
	for server:Dictionary in servers:
		render_server(server)
		
func create_server()->void:
	var server := {
		["name"]:"Untitled Server",
		["description"]:"",
		["ip"]:"127.0.0.1",
		["port"]:"1234"
	}
	servers.append(server)
	save_server(server)
	render_server(server)

func refresh_servers_file()->void:
	var f = FileAccess.open("user://servers.json", FileAccess.WRITE)
	for server in servers:
		var json_string = JSON.stringify(server, "", false)
		f.store_line(json_string)
	f.close()
	
func save_server(server:Dictionary)->void:
	var f = FileAccess.open("user://servers.json", FileAccess.READ_WRITE)
	if not f: f = FileAccess.open("user://servers.json", FileAccess.WRITE)
	var json_string = JSON.stringify(server, "", false)
	f.seek_end()
	f.store_line(json_string)
	f.close()
	
func load_servers()->void:
	var f = FileAccess.open("user://servers.json", FileAccess.READ)
	if not f: return
	var json = JSON.new()
	while f.get_position() < f.get_length():
		var json_string = f.get_line()
		var res = json.parse(json_string)
		if not res == OK:
			print("JSON Parse Error: ", json.get_error_message(), " in ", json_string, " at line ", json.get_error_line())
			continue
		servers.append(json.data)
	f.close()
		
func render_server(server:Dictionary)->void:
	var card = SERVER_CARD.instantiate()
	for key in server.keys():
		print(key)
		print(server[key])
		
	(card.get_node("%Delete") as Button).button_down.connect(func()->void:
		card.queue_free()
		servers.erase(server)
		refresh_servers_file()
		)
	server_grid.add_child(card)

func _on_create_pressed() -> void:
	create_server()
