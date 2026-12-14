extends Node3D

var Tutorial := false
var Credits := false

func _process(_delta: float) -> void:

	$Node2D/Tutorial2.visible = Tutorial
	$Node2D/credits.visible  = Credits

func _on_credits_pressed() -> void:

	if Credits:
		$Node2D/Title.visible = true
		Credits = false
	else:
		$Node2D/Title.visible = false
		Tutorial = false
		Credits = true

func _on_play_mouse_entered() -> void:
	$Node2D/Play.modulate = Color(3.046, 3.046, 3.046, 1.0)

func _on_play_mouse_exited() -> void:
	$Node2D/Play.modulate = Color(1.0, 1.0, 1.0, 1.0)

func _on_tutorial_pressed() -> void:
	
	if Tutorial:
		$Node2D/Title.visible = true
		Tutorial = false
	else:
		$Node2D/Title.visible = false
		Tutorial = true
		Credits = false


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Stages/main_stage.tscn")
