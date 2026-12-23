extends Node2D

var cooked_patty = preload("res://scenes/cheezebuzz/cooked_patty.tscn")

@onready var cooked_pattypic: Sprite2D = $Area2D/cooked_pattypic
@onready var pattyp: Node2D = $order/patty
@onready var pattyo: Node2D = $"../../order/patty"

var draggable := false
var is_inside_droppable := false
var body_ref
var offset:Vector2
var lettuce:Node2D
var cooked_pattyi
func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if draggable:
		if Input.is_action_just_pressed("left_click") and draggable and Global.patty_cooked:
			if !Global.patty_burned:
				cooked_pattyi = cooked_patty.instantiate()
				cooked_pattyi.global_position=get_global_mouse_position()
				cooked_pattyi.name = 'patty'
				pattyo.add_child(cooked_pattyi,true)
				offset = cooked_pattyi.global_position - get_global_mouse_position()
				Global.is_dragging=true
			
		if Input.is_action_pressed("left_click") and Global.is_dragging and Global.patty_cooked:
			cooked_pattyi.global_position = get_global_mouse_position() + offset
		elif  Input.is_action_just_released("left_click"):
			Global.patty_cooked = false
			Global.is_dragging = false
			draggable = false

func _on_area_2d_mouse_entered() -> void:
	if not Global.is_dragging:
		draggable=true

func _on_area_2d_mouse_exited() -> void:
	if not Global.is_dragging:
		draggable=false
