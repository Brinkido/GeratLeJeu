extends Node

var heure : float
var time : float
@export var music: AudioStream

# Called when the node enters the scene tree for the first time.
func _ready():

	Music.crossfade_to(music)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#print("gameHEURE :", heure)
	time += delta
	heure = get_sine()

func get_sine():
	return sin(time * 0.4) * 24
