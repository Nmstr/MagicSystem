extends Node2D

var curve: Curve2D
@onready var path: Path2D = $Path
@onready var follow: PathFollow2D = $Path/PathFollow
@onready var geometry: Node2D = $Geometry
@export var speed := 300.0


func _ready() -> void:
	path.curve = curve


func _process(delta: float) -> void:
	follow.progress += speed * delta
	geometry.position.x = follow.position.x
	geometry.position.y = follow.position.y

	if follow.progress_ratio >= 1.0:
		queue_free()


func set_path(new_curve: Curve2D) -> void:
	curve = new_curve

