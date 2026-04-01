extends Area2D
@onready var water_splash: AudioStreamPlayer = $WaterSplash




func _on_body_entered(body: Node2D) -> void:
	water_splash.play()
