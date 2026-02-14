extends Sprite2D

@onready var sunlight = $"../../../SUNLIGHT"
@onready var sun_pointlight = $PointLight2D
@onready var game_manager = %GameManager

var heure
var dawn = 5
var sunrays = 500
var tint = 1
var t := 0.0
var speed := 0.1

var r = 0
var v = 0
var b = 0

@onready var gradient = sun_pointlight.texture.gradient
var color_start := Color(1,1,0)
var color_end := Color(r,v,b)
@onready var midground = $"../../MIDGROUND"

func _ready():
	heure = game_manager.heure
	
	#print("viewport size:", get_viewport_rect().size)
	position = get_viewport_rect().size / 2 + Vector2(0, heure)
	#print("sprite position:", position)# Replace with function body.
	$PointLight2D.energy = sunrays
	gradient.set_color(0, color_start)
	gradient.set_color(0, color_end)
	#sun_pointlight.texture.gradient = gradient

func _process(delta):
	#print(self.global_position)
	heure = game_manager.heure
	#print("heure.soleil :", heure)
	#print("sprite position:", position)
	#print("viewport size:", get_viewport_rect().size)
	position = get_viewport_rect().size / 2 + Vector2(0, 300 - (heure * 22))
	#sun_pointlight.position = position
	#print ("Sun Height:", position.y)
	#print(get_viewport_rect().size)
	
	r += 0.05 * delta
	v += 0.01 * delta
	b += 0.001 * delta
	
	
	
	$PointLight2D.energy = sunrays
	#light -= (sunlight.dawn * 1.1) * delta
	
	#print ("SUNRAYS ", sunrays)
	#sunrays -= heure
	
	#if sunrays < 0:
		#sunrays = 0
		
	#if sunlight.light < -0.2:
		#midground.z_index = 3
		
	t = clamp(t + delta * speed, 0.0, 1.0)
	#var new_color = color_start.lerp(color_end, t)
	
	#print("sunpoint:", light)
