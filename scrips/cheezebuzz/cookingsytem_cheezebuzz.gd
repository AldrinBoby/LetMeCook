extends Node2D
@onready var cheese_piece: Area2D = $order/cheese_piece
@onready var food_pos: Marker2D = $foodPos

var in_plate:=false

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_released("left_click") and in_plate:
		in_plate = false
		for cheese in get_tree().get_nodes_in_group("cheese"):
			var move = cheese.create_tween()
			move.tween_property(cheese,"global_position",food_pos.global_position,0.4)
		Global.cburger.cheese += 1
		print(Global.cburger.cheese)
func _on_plate_area_entered(area: Area2D) -> void:
	if area.is_in_group("cheese"):
		in_plate=true

	
