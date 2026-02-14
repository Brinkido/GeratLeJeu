extends CharacterBody2D


const SPEED = 500.0
const JUMP_VELOCITY = -400.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var anim_sprite = $AnimatedSprite2D
@onready var lanterne = $Lanterne
@onready var sunlight = $"../SUNLIGHT"
@onready var game_manager: Node = %GameManager
@onready var inventaire = $Inventaire

func _physics_process(delta):
	# Add the gravity.
	#print(self.global_position)
	
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle Jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	

	var direction = Input.get_axis("ui_left", "ui_right")
	
	if direction > 0:
		anim_sprite.flip_h = false
	elif direction < 0:
		anim_sprite.flip_h = true
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if sunlight.light < -0.5:
		lanterne.enabled = true
		lanterne.energy = lerp(0, 10, 0.1)
		
	else:
		lanterne.enabled = false
		
#Inventaire

	if Input.is_action_just_pressed("OuvrirInventaire"):
		inventaire.visible = !inventaire.visible

	move_and_slide()
