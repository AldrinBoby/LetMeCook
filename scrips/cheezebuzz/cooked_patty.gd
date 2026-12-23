extends Node2D
@onready var cooked_pattypic: Sprite2D = $Area2D/cooked_pattypic
@onready var cooked_patty: Node2D = $"."
@onready var pattyp: Node2D = $order/patty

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
			name = 'patty'
			reparent(pattyp,true)
			offset = cooked_patty.global_position - get_global_mouse_position()
			Global.is_dragging=true
			
		if Input.is_action_pressed("left_click") and Global.is_dragging:
			cooked_patty.global_position = get_global_mouse_position() + offset
		elif  Input.is_action_just_released("left_click"):
			Global.is_dragging = false
			draggable = false

func _on_area_2d_mouse_entered() -> void:
	if not Global.is_dragging:
		draggable=true
		cooked_pattypic.scale= Vector2(6,6)

func _on_area_2d_mouse_exited() -> void:
	if not Global.is_dragging:
		draggable=false
		cooked_pattypic.scale= Vector2(5,5)
