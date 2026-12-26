class_name SpellAction
extends RefCounted


var components: Array[SpellComponent]


func add_component(component: SpellComponent) -> void:
	components.append(component)


func _get_shape_components() -> Array[ShapeComponent]:
	return components.filter(
		func(component):
			return component is ShapeComponent
	)


func _get_movement_components() -> Array[MovementComponent]:
	return components.filter(
		func(component):
			return component is MovementComponent
	)


func validate() -> Result:
	var shape_components = _get_shape_components()
	if shape_components.is_empty():
		return Result.fail(
			"SPELL_VALIDATION_NO_SHAPE"
			)

	return Result.ok()


func construct_shape() -> PackedScene:
	var shape_components = _get_shape_components()

	# TODO: Handle multiple shape components

	if shape_components.is_empty():
		return
	return shape_components[0].shape


func construct_element() -> ElementComponent:
	var element_components = components.filter(
		func(component):
			return component is ElementComponent
	)

	# TODO: Handle elements properly, for now this is enough; we do not do rendering in a good way anyways for now

	if element_components.is_empty():
		return
	return element_components[0]


func construct_path() -> Curve2D:
	var movement_components = _get_movement_components()

	# TODO: Handle multiple movement components

	if movement_components.is_empty():
		return
	return movement_components[0].path


