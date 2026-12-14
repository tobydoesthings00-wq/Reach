extends Node3D

var Speed
var Startpos1
var Startpos2

func _ready() -> void:

	Startpos1 = $Street.global_position.z
	Startpos2 = $Street2.global_position.z

func _process(delta: float) -> void:

	Speed = $"../Street".speed

	if $"../Street".Gamerunning:

		$Street.global_position.z += Speed * delta
		$Street2.global_position.z += Speed * delta

		if $Street2.global_position.z > Startpos1:
			$Street2.global_position.z = Startpos2
			$Street.global_position.z = Startpos1
