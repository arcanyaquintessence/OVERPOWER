extends Node

@onready var canvas:CanvasLayer;

enum MENU {
	NONE,
	SERVER_LIST,
	PAUSE
}

var menus = {
	MENU.SERVER_LIST: preload("res://overpower/ui/server_list/menu_server_list.tscn").instantiate(),
	MENU.PAUSE: preload("res://overpower/ui/pause_menu/pause_menu.tscn").instantiate(),
}
var current:MENU

func _ready() -> void:
	canvas = get_tree().root.get_node_or_null("%CanvasLayer")
	if not canvas:
		canvas = CanvasLayer.new()
		canvas.unique_name_in_owner = true
		get_tree().root.add_child.call_deferred(canvas)

func unload_menu(id:MENU):
	pass

func load_menu(id:MENU):
	call_deferred("_deferred_load_menu", id)

func _deferred_load_menu(id:MENU):
	var container = canvas.get_node_or_null("Menu")
	if not container:
		var menu_node = Node.new()
		menu_node.set_name("Menu")
		canvas.add_child(menu_node)
		container = menu_node
	
	for menu_child in container.get_children():
		var anim_plr:AnimationPlayer = menu_child.get_node_or_null("AnimationPlayer")
		if anim_plr and anim_plr.has_animation("close"):
			anim_plr.play("close")
			anim_plr.animation_finished.connect(
				func()->void:
					container.remove_child(menu_child)
					)
		else:
			container.remove_child(menu_child)
	
	if id == MENU.NONE and id == current: current = MENU.NONE; return
	current = id
	
	var menu = menus[id]
	container.add_child(menu)
	
	var anim_plr:AnimationPlayer = menu.get_node_or_null("AnimationPlayer")
	if anim_plr and anim_plr.has_animation("open"):
		anim_plr.play("open")
