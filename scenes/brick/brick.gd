class_name Brick
extends RigidBody3D

@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

const TABLE_GROUP: String = "Table"


func _on_sleeping_state_changed() -> void:
	if sleeping:
		if !GameState.game_over:
			SignalHub.emit_brick_landed(position.y)

		if sleeping_state_changed.is_connected(_on_sleeping_state_changed):
			sleeping_state_changed.disconnect(_on_sleeping_state_changed)


func _on_body_entered(body: Node) -> void:
	audio_stream_player_3d.play()

	if body.is_in_group(TABLE_GROUP) && !GameState.game_over:
		SignalHub.emit_game_over()
