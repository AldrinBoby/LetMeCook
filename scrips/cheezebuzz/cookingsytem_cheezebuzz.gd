extends Node2D
@onready var food_pos: Marker2D = $foodPos


var in_plate_cheese:=false
var in_plate_lettuce:=false
var in_plate_tomato:=false


func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_released("left_click") and in_plate_cheese:
		in_plate_cheese = false
		for cheese in get_tree().get_nodes_in_group("cheese"):
			var move = cheese.create_tween()
			move.tween_property(cheese,"global_position",food_pos.global_position,0.4)
		Global.cburger.cheese += 1
	
	if Input.is_action_just_released("left_click") and in_plate_lettuce:
		in_plate_lettuce = false
		for lettuce in get_tree().get_nodes_in_group("lettuce"):
			var movel = lettuce.create_tween()
			movel.tween_property(lettuce,"global_position",Vector2(-224.0,92),0.4)
		Global.cburger.lettuce += 1
		print(Global.cburger.lettuce)

	if Input.is_action_just_released("left_click") and in_plate_tomato:
		in_plate_lettuce = false
		for tomato in get_tree().get_nodes_in_group("tomato"):
			var movet = tomato.create_tween()
			movet.tween_property(tomato,"global_position",Vector2(-140,150),0.4)
		Global.cburger.lettuce += 1
		print(Global.cburger.lettuce)

func _on_plate_area_entered(area: Area2D) -> void:
	if area.is_in_group("cheese"):
		in_plate_cheese=true
	if area.is_in_group("lettuce"):
		in_plate_lettuce=true
	if area.is_in_group("tomato"):
		in_plate_tomato=true
	
	
