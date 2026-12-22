extends Node2D
@onready var cheesepic: Sprite2D = $"lettuce,tomato,cheeze/cheese/cheesepic"

var cheese_piece = preload("res://scenes/cheezebuzz/cheese_piece.tscn")

var cheese_can_spawn := true
var draggable := false
var is_inside_droppable := false
var body_ref
var offset:Vector2
var cheese:Node2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if draggable:
		if Input.is_action_just_pressed("left_click") and draggable:
			cheese = cheese_piece.instantiate()
			get_tree().current_scene.add_child(cheese)
			offset = cheese.global_position - get_global_mouse_position()
			Global.is_dragging=true
			
		if Input.is_action_pressed("left_click") and Global.is_dragging:
			cheese.global_position = get_global_mouse_position() + offset
		elif  Input.is_action_just_released("left_click"):
			Global.is_dragging = false
			draggable = false
	print(Global.is_dragging , draggable)
func _on_cheesearea_mouse_entered() -> void:
	if not Global.is_dragging:
		draggable=true
		cheesepic.scale= Vector2(6,6)
	
func _on_cheesearea_mouse_exited() -> void:
	cheese_can_spawn = true
	if not Global.is_dragging:
		draggable=false
		cheesepic.scale= Vector2(5,5)

func _on_cheesearea_body_entered(body: Node2D) -> void:
	if body.is_in_group('burger'):
		is_inside_droppable = true

func _on_cheesearea_body_exited(body: Node2D) -> void:
	if body.is_in_group('burger'):
		is_inside_droppable =false
