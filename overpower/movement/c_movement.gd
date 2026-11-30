extends Component
class_name C_Movement

var movement_time:float = 0.0
@export var speed:float = 12.0
@export var acceleration:float = 8.0

func _init(_speed:float=12.0, _acceleration:float=8.0) -> void:
	speed = _speed
	acceleration = _acceleration
