extends DirectionalLight2D

@onready var game_manager = %GameManager
@onready var sun_pointlight = $"../DESERT_JOUR/SOLEIL/SoleilJour/PointLight2D"
@onready var sun = $"../DESERT_JOUR/SOLEIL/SoleilJour"

var dawn = 0
var heure
var light = 1
var light_min = -1.3
var light_max = 0.25

# Called when the node enters the scene tree for the first time.
func _ready():
	self.energy = light
	heure = game_manager.heure
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	#print("light:", self.energy)
	#print("dawn:", dawn)
	#print("")
	self.energy = light
	heure = game_manager.heure
	dawn = 0.05
	light += (heure * 0.05) * dawn
	
	if light < light_min :
		light = light_min
		
	if light > 0.1 :
		dawn = 0.001
	
	if light < 0.05:
		dawn = 1000
		
	if light > light_max:
		light = light_max

	if sun.position.y < 350:
		light_max = 0.5
