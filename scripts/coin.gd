extends Area2D
@onready var coin: Area2D = $"."
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

@onready var audio_stream_player: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var game_manager: Node = $"../../Game Manager"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	collision_shape.disabled = true
	game_manager.add_coin()
	audio_stream_player.play()
	coin.visible = false
	await audio_stream_player.finished
	queue_free()
