extends Node

#[Header("Random Startup Number")]
#[SerializeField]
var RandomNumber: int

#[Header("Stuff")]
@export var FlashLight: Light3D

func _ready() -> void:
	RandomNumber = randi_range(0, 45)
	if RandomNumber == 6 && FlashLight != null: # (Ben132231) This code doesn't even work since the flashlight on the player object isn't accessible.
		FlashLight.light_color = Color.GREEN