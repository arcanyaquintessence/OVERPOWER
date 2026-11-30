extends System
class_name MovementSystem

func query() -> QueryBuilder:
	return q.with_all([C_Movement]).enabled()

func process(entities: Array[Entity], _components: Array, dt: float) -> void:
	for entity:Entity in entities:
		var body := entity as Node as CharacterBody3D
		var c_movement := entity.get_component(C_Movement) as C_Movement
		c_movement.movement_time += 1
		body.velocity.x = c_movement.wish_dir.x
		body.velocity.z = c_movement.wish_dir.z
		body.velocity.y -= ProjectSettings.get_setting("physics/3d/default_gravity") * dt
		body.move_and_slide()
