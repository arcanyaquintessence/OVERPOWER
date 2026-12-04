extends Node

func _ready() -> void:
	UI.load_menu(UI.MENU.SERVER_LIST)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		UI.load_menu(UI.MENU.PAUSE)
