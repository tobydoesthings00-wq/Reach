extends CharacterBody3D

@export var CheckpointScene : PackedScene
@export var ObstacleScene : PackedScene

const Randomposition = 30

var checkpoint := 0
var Gameover := false
var Gamerunning := false
var score := 0
var Checkpoint_distance := 1000 #spawn checkpoint 320 units before arrival
var UnitsAdvanced = 0
var Difficulty := 1
var Obstacles : Array
var checkpoints : Array

var Checkpoint_distanceleft := 680
var Unitsspawnleft := 0.0
var Unitsspawn := 50.0

var Tank_max = 160.0
var Boost_tank := 160.0
var Boost_add := 1
var Boost := false
var boost_innactive := false

var Speed_max := 120
var NormalSpeed = 60
var speed = 120

var Invulnerable := false


func _process(delta: float) -> void:

	$Motor.pitch_scale = (speed * 0.01) +0.1

	if speed > Speed_max:
		speed = Speed_max

	if Boost_tank < 0:
		Boost_tank = 0

	if Boost_tank > Tank_max:
		Boost_tank = Tank_max

	if Gamerunning:
		score += int(speed * delta)
		_Obstacle_generation()
		_advance(delta)

		for Obstacle in Obstacles:
			Obstacle.position.z += speed * delta
			if Obstacle.global_position.z >= $"../Player".global_position.z + 30:
				Obstacles[0].queue_free()
				Obstacles.pop_front()

		for Point in checkpoints:
			Point.position.z += speed * delta
			if Point.global_position.z >= $"../Player".global_position.z + 30:
				checkpoints[0].queue_free()
				checkpoints.pop_front()

	elif Input.is_anything_pressed() and not Gameover:
		Gamerunning = true
		$BGmusic.play()
		$Timer.start()

	if Gameover:
		if not speed == 0:
			speed -= 1
		if $BGmusic.pitch_scale >= 0.01:
			$BGmusic.pitch_scale -= 0.01

func _Obstacle_generation():

	if Unitsspawnleft <= 0:
		Unitsspawnleft = Unitsspawn
		_create_clone()

func _advance(delta):

	if Input.is_action_pressed("Boost") and Boost_tank > 0 and not boost_innactive:
		speed += Boost_add
		Boost_tank -= 40 * delta
	elif speed > NormalSpeed:
		speed -= 1
	elif speed < NormalSpeed:
		speed += 1

	UnitsAdvanced += speed * delta
	Unitsspawnleft -= speed * delta
	#print(int(UnitsAdvanced))
	#print(int(speed))

	if UnitsAdvanced >= Checkpoint_distanceleft:
		UnitsAdvanced = 0 - 320
		generate_checkpoint()


func _create_clone():
	for i in randi_range(1,Difficulty):
		var Obstacle = ObstacleScene.instantiate()
		Obstacle.position.z = 0
		Obstacle.position.x = randi_range(-20,20)
		add_child(Obstacle)
		Obstacles.append(Obstacle)

func hit():

	if not Invulnerable:
		speed /= 2
		Boost_tank -= 120
		boost_innactive = true
		Invulnerable = true
		await get_tree().create_timer(0.2).timeout
		boost_innactive = false
		Invulnerable = false

func _on_timer_timeout() -> void:
	Gamerunning = false
	Gameover = true

func generate_checkpoint():
	var Point = CheckpointScene.instantiate()
	Point.position.z = 0
	add_child(Point)
	checkpoints.append(Point)

func Checkpointt():
	if not Gameover:
		$Checkkk.play()
		checkpoint += 1
		Speed_max += 10
		UnitsAdvanced = 0
		Checkpoint_distanceleft += Checkpoint_distance
		$Timer.start($Timer.time_left + 20)
		if Difficulty <= 4:
			Difficulty += 1
			Unitsspawn -= 5
