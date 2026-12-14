extends CharacterBody3D

const Animation_list := ["default","default_boost","left","left_boost","right","right_boost","jump","die"]

var Animation_playing := "default"
var CanSideDashLeft := false
var CanSideDashRight := false
var steering := "left"
var SPEED = 10
var Steer_max = 80
var JUMP_VELOCITY = 10
var actual_velocity = 0
var Invulnerable = false

func _physics_process(delta: float) -> void:

	if $"../Street".Gameover:
		SPEED = 0

	if not $AnimatedSprite3D.animation == "&" + Animation_playing:
		$AnimatedSprite3D.play(Animation_playing)

	if Input.is_action_pressed("Boost"):
		Animation_playing = Animation_list[1]
	else:
		Animation_playing = Animation_list[0]

	position.z = 30

	if not is_on_floor():
		velocity += get_gravity() * delta
		if not Input.is_action_pressed("Jump"):
			velocity += (get_gravity() * 3) * delta

#region Basic Movement

	if CanSideDashLeft and Input.is_action_just_pressed("Dash") and not $"Tonk!/dash".playing:
		velocity.x = -80
		print("dashleft")
		$"Tonk!/dash".play()
	if CanSideDashRight and Input.is_action_just_pressed("Dash")and not $"Tonk!/dash".playing:
		velocity.x = 80
		print("dashright")
		$"Tonk!/dash".play()

	if Input.is_action_pressed("Left"):
		steering = "left"
		velocity.x += -SPEED 
		if Input.is_action_pressed("Boost"):
			Animation_playing = Animation_list[3]
		else:
			Animation_playing = Animation_list[2]
	if Input.is_action_pressed("Right"):
		steering = "right"
		velocity.x += SPEED 
		if Input.is_action_pressed("Boost"):
			Animation_playing = Animation_list[5]
		else:
			Animation_playing = Animation_list[4]

	if Input.is_action_just_pressed("Left") and not Invulnerable:
		_bufferLeft()
	if Input.is_action_just_pressed("Right") and not Invulnerable:
		_bufferRight()

#slowly decreases the speed
	if velocity.x > 0:
		velocity.x -= 3
	elif velocity.x < 0:
		velocity.x += 3

#endregion

#region Doesnt let the speed increase over the maximum

	if velocity.x > Steer_max:
		velocity.x = Steer_max

	if velocity.x < -Steer_max:
		velocity.x = -Steer_max

	if velocity.x > -2 and velocity.x < 2 and not Input.is_action_pressed("Left") and not Input.is_action_pressed("Right"):
		velocity.x = 0

#endregion

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		$"Tonk!/Jump!".play()
		velocity.y += 0.5
		velocity.y = JUMP_VELOCITY
	if not is_on_floor():
		Animation_playing = Animation_list[6]

	$AnimatedSprite3D.rotation_degrees.z = velocity.x * -0.5

	if is_on_wall():
		velocity.x = actual_velocity * -1.5
		$"Tonk!".play()

	actual_velocity = velocity.x
	$Camera3D.position.z = ($"../Street".speed * 0.1) + 2

	move_and_slide()


func _bufferLeft():
	CanSideDashRight = false
	CanSideDashLeft = true

func _bufferRight():
	CanSideDashLeft = false
	CanSideDashRight = true

func hit():
	if Invulnerable == false:
		$"Tonk!/Ouch".play()
		velocity.x = 0
		SPEED = 0
		Invulnerable = true
		await get_tree().create_timer(0.2).timeout
		SPEED = 10
		await $"Tonk!/Ouch".finished
		Invulnerable = false
