extends CharacterBody3D

const Easy := ["Bag","Can"]
const Medium := ["Cone","Stopthing"]
const Hard := ["Metal","Bricks"]

const Types := ["Green","Yellow","Red","Grey"]
var Destroyed := false
var Type := "Green"
var Breaking_Speed := 0
var Granted_boost := 20
var breakable := true

func _ready() -> void:

	Type = Types[randi_range(0,3)]

	if Type == "Green":
		$AnimatedSprite3D.modulate = Color(0.0, 1.0, 0.0, 1.0)
		$AnimatedSprite3D.play(Easy[randi_range(0,1)])
	elif Type == "Yellow":
		$AnimatedSprite3D.modulate = Color(1.0, 0.700, 0.0, 1.0)
		$AnimatedSprite3D.play(Medium[randi_range(0,1)])
		Breaking_Speed = 80
		Granted_boost = 40
	elif Type == "Red":
		$AnimatedSprite3D.modulate = Color(1.0, 0.0, 0.0, 1.0)
		$AnimatedSprite3D.play(Hard[randi_range(0,1)])
		Breaking_Speed = 110
		Granted_boost = 80
	elif Type == "Grey":
		$AnimatedSprite3D.modulate = Color(1.0, 1.0, 1.0, 1.0)
		$AnimatedSprite3D.play("Tungsten")
		breakable = false
		Granted_boost = 0

func _process(_delta: float) -> void:

	if not Destroyed and $"Destroy collision".overlaps_body(get_tree().get_first_node_in_group("GameLogic")) and breakable and get_parent().speed >= Breaking_Speed:

		get_parent().Boost_tank += Granted_boost
		get_parent().score += Granted_boost
		$"Destroy collision".monitoring = false
		$"hit collision".monitoring = false
		$"hit collision/Hit! sound".pitch_scale = randf_range(0.8,1.2)
		$"hit collision/Hit! sound".play()
		$AnimatedSprite3D.play("Destroyed")
		Destroyed = true

	elif not Destroyed and $"hit collision".has_overlapping_bodies():
		get_tree().call_group("GameLogic","hit")
		Destroyed = true
