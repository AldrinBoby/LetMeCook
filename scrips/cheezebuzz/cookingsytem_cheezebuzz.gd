extends Node2D
@onready var cheese_piece: Area2D = $order/cheese_piece
@onready var food_pos: Marker2D = $foodPos

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_plate_area_entered(area: Area2D) -> void:
	if area.is_in_group("cheese"):
		for cheese in get_tree().get_nodes_in_group("cheese"):
			cheese.global_position =food_pos.global_position
			print(cheese.global_position)
