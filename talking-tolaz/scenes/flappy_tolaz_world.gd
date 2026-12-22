extends Node2D

@onready var tubes : PackedScene = preload("res://stuff/tubes.tscn")

func _ready() -> void:
	Autoload.score = 0

func _process(delta: float) -> void:
	$CanvasLayer/Control/Label.text = str(Autoload.score)

func _on_timer_timeout() -> void:
	var tubesInstance = tubes.instantiate()
	tubesInstance.position.x = 730
	tubesInstance.position.y = randi_range(100,400)
	add_child(tubesInstance)
	$Timer.start()
	pass # Replace with function body.


func _on_area_2d_body_entered(body: Node2D) -> void:
	get_tree().reload_current_scene()


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/testing_area.tscn")
