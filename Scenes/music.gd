extends Node

# References to the nodes in our scene
@onready var _anim_player := $AnimationPlayer
@onready var EveryGrain := $EveryGrain
@onready var MoonlitDunes := $MoonlitDunes


# crossfades to a new audio stream
func crossfade_to(audio_stream: AudioStream) -> void:
	# If both tracks are playing, we're calling the function in the middle of a fade.
	# We return early to avoid jumps in the sound.
	if EveryGrain.playing and MoonlitDunes.playing:
		return

	# The `playing` property of the stream players tells us which track is active. 
	# If it's track two, we fade to track one, and vice-versa.
	if MoonlitDunes.playing:
		EveryGrain.stream = audio_stream
		EveryGrain.play()
		_anim_player.play("fadeToGrain")
	else:
		MoonlitDunes.stream = audio_stream
		MoonlitDunes.play()
		_anim_player.play("fadeToMoonlit")
