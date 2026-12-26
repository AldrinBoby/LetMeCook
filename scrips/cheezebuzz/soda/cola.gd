extends Node2D

@onready var colapic: Sprite2D = $colapic

@onready var soda: Node2D = $"../../../../order/soda"

var full_cola = preload("res://scenes/cheezebuzz/full_cola.tscn")
var draggable:=false
var cola
var offset 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if draggable:
		if Global.cola_full:
			if Input.is_action_just_pressed("left_click") and draggable:
				cola = full_cola.instantiate()
				cola.global_position= get_global_mouse_position()
				cola.name = 'cola'
				soda.add_child(cola,true)
				offset = cola.global_position - get_global_mouse_position()
				Global.is_dragging=true
				colapic.scale=Vector2(5,5)
				
			if Input.is_action_pressed("left_click") and Global.is_dragging:
				cola.global_position = get_global_mouse_position() + offset
			elif  Input.is_action_just_released("left_click"):
				Global.is_dragging = false
				draggable = false
				Global.cola_full=false



func _on_colaarea_mouse_entered() -> void:
	if !Global.is_dragging:
		draggable=true
		if Global.cola_full:
			colapic.scale=Vector2(6,6)
func _on_colaarea_mouse_exited() -> void:
	if not Global.is_dragging:
		draggable=false
		if Global.cola_full:
			colapic.scale=Vector2(5,5)
