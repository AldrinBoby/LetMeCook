extends Node2D

@onready var spritepic: Sprite2D = $spritepic

@onready var soda: Node2D = $"../../../../order/soda"

var full_sprite = preload("res://scenes/cheezebuzz/full_sprite.tscn")
var draggable:=false
var sprite
var offset 
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if draggable:
		if Global.sprite_full:
			if Input.is_action_just_pressed("left_click") and draggable:
				sprite = full_sprite.instantiate()
				sprite.global_position= get_global_mouse_position()
				sprite.name = 'sprite'
				soda.add_child(sprite,true)
				offset = sprite.global_position - get_global_mouse_position()
				Global.is_dragging=true
				spritepic.scale=Vector2(5,5)
				
			if Input.is_action_pressed("left_click") and Global.is_dragging:
				sprite.global_position = get_global_mouse_position() + offset
			elif  Input.is_action_just_released("left_click"):
				Global.is_dragging = false
				draggable = false
				Global.sprite_full=false

func _on_spritearea_mouse_entered() -> void:
	if !Global.is_dragging:
		draggable=true
		if Global.sprite_full:
			spritepic.scale=Vector2(6,6)

func _on_spritearea_mouse_exited() -> void:
	if not Global.is_dragging:
		draggable=false
		if Global.sprite_full:
			spritepic.scale=Vector2(5,5)
