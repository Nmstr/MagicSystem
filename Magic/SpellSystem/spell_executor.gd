class_name SpellExecutor
extends RefCounted


var spell_container := preload("res://Magic/SpellSystem/SpellContainer.tscn")
var caster


static func create(spell_caster) -> SpellExecutor:  # TODO: Move to C# so a proper interface can be used instead of just hoping the caster supports all that is needed
	var executor = SpellExecutor.new()
	executor.caster = spell_caster
	return executor


func cast(context: SpellContext) -> void:
	var validation_result := context.validate()
	if not validation_result.success: return

	for action in context.actions:
		_cast_action(action)


func _cast_action(action: SpellAction) -> void:
	var spell_instance = spell_container.instantiate()
	spell_instance.position.x = caster.position.x
	spell_instance.position.y = caster.position.y

	var shape := action.construct_shape().instantiate()
	spell_instance.get_node("Geometry").add_child(shape)


	var shader := action.construct_element().shader
	for child in shape.get_children():
		if child is MeshInstance2D:
			child.material = shader


	var movement := action.construct_path()
	spell_instance.set_path(movement)

	caster.get_tree().root.add_child(spell_instance)

