extends Node2D

const ANIMAL = preload("uid://c7w7n6p6a4lyb")
const MAIN = preload("uid://cxsucghti0puq")

@onready var animal_start: Marker2D = $Animal_start

func _ready() -> void:
	spawn_animal()
func _enter_tree() -> void:
	SignalHub.on_animal_died.connect(spawn_animal)
func spawn_animal() -> void:
	var animal = ANIMAL.instantiate()
	animal.position = animal_start.position
	add_child(animal)
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("esc") == true:
		get_tree().change_scene_to_packed(MAIN)
