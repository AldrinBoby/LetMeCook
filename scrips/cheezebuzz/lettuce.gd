extends Node2D
@onready var lettucepic: Sprite2D = $lettucepic
@onready var lettucep: Node2D = $"../../order/lettuce"


var lettuce_piece = preload("res://scenes/cheezebuzz/lettuce_piece.tscn")
var cheese_can_spawn := true
var draggable := false
var is_inside_droppable := false
var body_ref
var offset:Vector2
var lettuce:Node2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if draggable:
		if Input.is_action_just_pressed("left_click") and draggable:
			lettuce = lettuce_piece.instantiate()
			lettuce.name = 'lettuce'
			lettucep.add_child(lettuce,true)
			offset = lettuce.global_position - get_global_mouse_position()
			Global.is_dragging=true
			
		if Input.is_action_pressed("left_click") and Global.is_dragging:
			lettuce.global_position = get_global_mouse_position() + offset
		elif  Input.is_action_just_released("left_click"):
			Global.is_dragging = false
			draggable = false

func _on_lettucearea_mouse_entered() -> void:
	if not Global.is_dragging:
		draggable=true
		lettucepic.scale= Vector2(6,6)
func _on_lettucearea_mouse_exited() -> void:
	cheese_can_spawn = true
	if not Global.is_dragging:
		draggable=false
		lettucepic.scale= Vector2(5,5)
