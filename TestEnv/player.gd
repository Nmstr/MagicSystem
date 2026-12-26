extends CharacterBody2D


@export var speed = 400
@onready var spell_executor: SpellExecutor

var fireball_spell: SpellContext
var water_spell: SpellContext

func _ready() -> void:
	spell_executor = SpellExecutor.create(self)

	fireball_spell = SpellContext.new()
	var action = SpellAction.new()

	action.add_component(load("res://Magic/Components/Shapes/sphere.tres"))
	action.add_component(load("res://Magic/Components/Movement/right.tres"))
	action.add_component(load("res://Magic/Components/Elements/fire.tres"))

	fireball_spell.add_action(action)



	water_spell = SpellContext.new()
	var action2 = SpellAction.new()
	
	action2.add_component(load("res://Magic/Components/Shapes/wall.tres"))
	action2.add_component(load("res://Magic/Components/Movement/forward.tres"))
	action2.add_component(load("res://Magic/Components/Elements/water.tres"))

	water_spell.add_action(action2)


func _physics_process(_delta):
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed

	move_and_slide()


func _input(event):
	if event.is_action_pressed("left_click"):
		if randi_range(1, 2) == 1:
			spell_executor.cast(fireball_spell)
		else:
			spell_executor.cast(water_spell)
