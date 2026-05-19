extends Node3D

# (Ben132231) It seems to match the naming scheme from Unity. I wandering if this was made by some AI...
# Plus it merged the scripts connected to the Eye Figure.

@onready var AudioSour: AudioStreamPlayer = $AudioSour
@onready var EyesImageObject: Sprite3D = $Sprite

var GlitchnessManagerScript: bool = false

@export var RandomGlitchAudioClips: Array[AudioStream]
var nextTime: float

var Timetime: float

@export var Player: Node3D

var glitchness: int = 0

func OnTriggerEnter(other: Node3D):
	if !EyesImageObject.visible:
		return

	if other.is_in_group("PlayerHand"):
		AudioSour.play()
		GlitchnessManagerScript = true
		EyesImageObject.visible = false

func _ready() -> void:
	nextTime = randf_range(45, 300)

func _process(delta: float) -> void:
	if GlitchnessManagerScript:
		Timetime += delta
		if Timetime > nextTime:
			AudioSour.stream = RandomGlitchAudioClips.pick_random()
			AudioSour.play()
			nextTime = randf_range(45, 300)
			Timetime = 0
			glitchness += 1
			if glitchness > 4:
				Player.PlayDeath(false)
				GlitchnessManagerScript = false
				AudioSour.stop()																																																																																																																				   # Hello Ben132231. I will like to tell you that making a recreation of one your maps and I'm learning how you make games. I will say how do you do this stuff. It took me forever to even learn what your using. Also I'm hiding this message for the fun of it. - The Player From The Unused.