extends Control

@onready var soundtrack: AudioStreamPlayer = %Soundtrack
@onready var anim_player: AnimationPlayer = %AnimationPlayer
@onready var pause_sfx: AudioStreamPlayer = $PauseSFX
@onready var unpause_sfx: AudioStreamPlayer = $UnpauseSFX

@onready var btn_resume: Control = $VBoxContainer/Buttons/Resume/Button
@onready var btn_settings: Control = $VBoxContainer/Buttons/Settings/Button
@onready var btn_exit: Control = $VBoxContainer/Buttons/Quit/Button

var state:bool = false

func _ready() -> void:
	state = visible
	#update()
	visible = true
	#soundtrack.play()
	
func _input(e: InputEvent) -> void:
	if e.is_action_pressed("pause"):
		#toggle()
		UI.load_menu(UI.MENU.PAUSE)

func toggle()->void:
	state = not state
	#update()
	
#func update()->void:
	#var stream:AudioStreamSynchronized = soundtrack.stream
	#if state:
	#	btn_resume.grab_focus(true)
	#	stream.set_sync_stream_volume(0, -40)
	#	stream.set_sync_stream_volume(1, -10)
	#	anim_player.play("open")
	#	pause_sfx.play()
	#else:
	#	stream.set_sync_stream_volume(0, -10)
	#	stream.set_sync_stream_volume(1, -40)
	#	anim_player.play("close")
	#	unpause_sfx.play()

func _on_resume_button_pressed() -> void:
	toggle()

func _on_settings_button_pressed() -> void:
	pass # Replace with function body.
	
func _on_host_button_pressed() -> void:
	pass # Replace with function body.

func _on_quit_button_pressed() -> void:
	get_tree().quit()
