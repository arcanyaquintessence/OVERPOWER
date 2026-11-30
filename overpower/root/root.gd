extends Node

@onready var world:World = $World

func _ready() -> void:
	ECS.world = world
	
func _process(dt: float) -> void:
	world.process(dt, "first")
	world.process(dt, "input")
	world.process(dt, "gameplay")
	world.process(dt, "ui")
	world.process(dt, "debug")
	world.process(dt, "last")

func _physics_process(dt: float) -> void:
	world.process(dt, "physics")
