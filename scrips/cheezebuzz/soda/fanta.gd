extends Node2D

@onready var fantapic: Sprite2D = $fantapic


@onready var soda: Node2D = $"../../../../order/soda"

var full_fanta = preload("res://scenes/cheezebuzz/full_fanta.tscn")
var draggable:=false
var fanta
var offset 
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if draggable:
		if Global.fanta_full:
			if Input.is_action_just_pressed("left_click") and draggable:
				fanta = full_fanta.instantiate()
				fanta.global_position= get_global_mouse_position()
				fanta.name = 'fanta'
				soda.add_child(fanta,true)
				offset = fanta.global_position - get_global_mouse_position()
				Global.is_dragging=true
				fantapic.scale=Vector2(5,5)
				
			if Input.is_action_pressed("left_click") and Global.is_dragging:
				fanta.global_position = get_global_mouse_position() + offset
			elif  Input.is_action_just_released("left_click"):
				Global.is_dragging = false
				draggable = false
				Global.fanta_full=false

func _on_fantaarea_mouse_entered() -> void:
	if !Global.is_dragging:
		draggable=true
		if Global.fanta_full:
			fantapic.scale=Vector2(6,6)
func _on_fantaarea_mouse_exited() -> void:
	if not Global.is_dragging:
		draggable=false
		if Global.fanta_full:
			fantapic.scale=Vector2(5,5)
