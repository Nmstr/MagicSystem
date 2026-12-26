class_name SpellContext
extends RefCounted


var actions: Array[SpellAction]


func add_action(action: SpellAction) -> void:
	actions.append(action)


func validate() -> Result:
	for action in actions:
		var result := action.validate()
		if result.success != true:
			return result
	return Result.ok()

