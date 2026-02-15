class_name Inventory
extends Control

var slots : Array[InventorySlot]
@onready var window : Panel = get_node("InventoryWindow")
@onready var info_text : Label = get_node("InventoryWindow/InfoText")
@export var starter_items : Array[Item]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
func toggle_window (open : bool):
	pass
func on_give_player_item (item : Item, amount : int):
	pass
func add_item (item : Item):
	pass
func remove_item (item : Item):
	pass
func get_slot_to_add (item : Item) -> InventorySlot:
	return null
func get_slot_to_remove (item : Item) -> InventorySlot:
	return null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
