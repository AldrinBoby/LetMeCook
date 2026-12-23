extends Node2D

@onready var tomatopic: Sprite2D = $tomatopic
@onready var tomatop: Node2D = $"../../order/tomato"


var tomato_piece = preload("res://scenes/cheezebuzz/tomato_piece.tscn")
var cheese_can_spawn := true
var draggable := false
var is_inside_droppable := false
var body_ref
var offset:Vector2
var tomato:Node2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if draggable:
		if Input.is_action_just_pressed("left_click") and draggable:
			tomato = tomato_piece.instantiate()
			tomato.name = 'tomato'
			tomatop.add_child(tomato,true)
			offset = tomato.global_position - get_global_mouse_position()
			Global.is_dragging=true
			
		if Input.is_action_pressed("left_click") and Global.is_dragging:
			tomato.global_position = get_global_mouse_position() + offset
		elif  Input.is_action_just_released("left_click"):
			Global.is_dragging = false
			draggable = false

func _on_tomatoarea_mouse_entered() -> void:
	if not Global.is_dragging:
		draggable=true
		tomatopic.scale= Vector2(6,6)
	
func _on_tomatoarea_mouse_exited() -> void:
	cheese_can_spawn = true
	if not Global.is_dragging:
		draggable=false
		tomatopic.scale= Vector2(5,5)
