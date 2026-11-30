extends Component
class_name C_GroundSpeed

@export var speed: float = 16.0
@export var accel: float = 8.0
@export var deccel: float = 8.0
@export var friction:float = 6.0

func _init(_speed: float = 16.0, _accel: float = 8.0, _deccel:float = 8.0, _friction= 6.0) -> void:
	speed = _speed
	accel = _accel
	deccel = _deccel
	friction = _friction
