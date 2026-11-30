extends System
class_name CleanupSystem

func query():
	return q.with_all([C_AwaitingCleamup])

func process(entities: Array[Entity], _components: Array, dt: float):
	for entity in entities:
		var pending = entity.get_component(C_AwaitingCleamup)
		if pending.delete_delay <= 0.0:
			cmd.remove_entity(entity)
		else:
			pending.delete_delay -= dt
