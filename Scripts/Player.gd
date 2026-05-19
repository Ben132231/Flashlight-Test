extends CharacterBody3D

# (Ben132231) It used the base template for CharacterBody3D. Whatever recreated my test project is lazy just like me.

@export var speed: float = 5.0
@export var jumpVelocity: float = 4.5
@export var sensativity: float = 0.5

@onready var cameraPivot: Node3D = $CameraPivot
@onready var camera: Camera3D = $CameraPivot/Camera

func _ready() -> void:
	Input.mouse_mode = Input.MouseMode.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	if isDead:
		return

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = jumpVelocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("Left", "Right", "Forward", "Backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()

func _input(event: InputEvent) -> void:
	if isDead:
		return

	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * sensativity))
		cameraPivot.rotate_x(deg_to_rad(-event.relative.y * sensativity))

	if event.is_action_pressed("MouseLock") && Input.mouse_mode == Input.MouseMode.MOUSE_MODE_CAPTURED:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event.is_action_pressed("Quit"):
		get_tree().quit()

@export var TimeUntilCloseGame: float = 3

@onready var audioSource: AudioStreamPlayer = $AudioSource

var isDead: bool = false

func PlayDeath(InstaDeath: bool):
	if InstaDeath:
		get_tree().quit()
		return
	isDead = true
	audioSource.play()
	await get_tree().create_timer(TimeUntilCloseGame).timeout
	get_tree().quit()
