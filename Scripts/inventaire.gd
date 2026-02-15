extends Node2D

@onready var grid = $GridContainer

func _ready() -> void:
	grid.columns = 5
	
	for i in range(20):
		var slot = TextureRect.new()
		slot.custom_minimum_size = Vector2(32, 32)
		slot.mouse_filter = Control.MOUSE_FILTER_STOP

func additem():
	print("item added")
	if grid:
		grid.get_child(0).texture = load("res://Sprites/items/sword.png")
	else:
		print("grid est null!")


func _process(delta: float) -> void:
	pass
