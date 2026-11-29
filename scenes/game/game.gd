extends Node

const BRICK_SCENE: PackedScene = preload("res://scenes/brick/brick.tscn")


func _enter_tree() -> void:
	GameState.load_high_score()


func _ready() -> void:
	GameState.game_over = false
	SignalHub.brick_dropped.connect(_on_brick_dropped)


func _on_brick_dropped(transform: Transform3D) -> void:
	var brick: Brick = BRICK_SCENE.instantiate()
	brick.transform = transform
	add_child(brick)
