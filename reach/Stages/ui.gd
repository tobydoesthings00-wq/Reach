extends Node2D

var checkpoint : int
var speed : int
var tank : int
var unit : int
var time_left : float
var score : int

func _process(_delta: float) -> void:

	$Timer.visible = $"../Street".Gamerunning

	checkpoint = $"../Street".checkpoint
	time_left = $"../Street/Timer".time_left
	speed = $"../Street".speed
	tank = int($"../Street".Boost_tank)
	unit = int($"../Street".UnitsAdvanced)
	score = $"../Street".score

	if time_left <= 3.0 and $"../Street".Gamerunning:
		$Timer.modulate = Color(1.0, 0.0, 0.0, 1.0)
		if not $alarm.playing:
			$alarm.play()
	else:
		$Timer.modulate = Color(1.0, 1.0, 1.0, 1.0)
		if $alarm.playing:
			$alarm.stop()

	$BoostTank/TextureProgressBar.value = tank
	$Debugtext.text = "Speed:" + str(speed) + "\nTank:" + str(tank) + "\nUnits:" + str(unit) + "\nScore:" + str(score)
	$Score.text = "Score:\n" + str(score)
	$Timer.text = str(time_left)

	$Pamirarlavelnose/flechita.rotation_degrees = -120 + (speed*2) - randi_range(-2,2)
	if $Pamirarlavelnose/flechita.rotation_degrees >= 125:
		$Pamirarlavelnose/flechita.rotation_degrees = 125
	$Camera2D.zoom.x = 2 - speed*0.002
	$Camera2D.zoom.y = 2 - speed*0.002

	if time_left <= 0 and $"../Street".Gameover:
		$BoostTank.visible = false
		$Pamirarlavelnose.visible = false
		$Score.visible = false
		$Timer.visible = false
		$Gameover.visible = true

	$Gameover.text = "Gameover :c\n" + "\nScore:\n" + str(score) + "\ncheckpoints reached: " + str($"../Street".checkpoint)


func _on_button_pressed() -> void:
	if $"../Street".Gameover:
		get_tree().change_scene_to_file("res://Stages/main_stage.tscn")


func _on_menu_pressed() -> void:
	if $"../Street".Gameover:
		get_tree().change_scene_to_file("res://Stages/Scenes/main_menu.tscn")
