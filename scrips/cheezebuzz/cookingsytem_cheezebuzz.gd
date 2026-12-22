extends Node2D
@onready var cheesepic: Sprite2D = $"lettuce,tomato,cheeze/cheese/cheesepic"

var draggable := false
var is_inside_droppable := false

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if draggable:
		pass
	
func _on_cheesearea_mouse_entered() -> void:
	if not Global.is_dragging:
		draggable=true
		cheesepic.scale= Vector2(6,6)
	
func _on_cheesearea_mouse_exited() -> void:
	if not Global.is_dragging:
		draggable=false
		cheesepic.scale= Vector2(5,5)

func _on_cheesearea_body_entered(body: Node2D) -> void:
	if body.is_in_group('burger'):
		is_inside_droppable = true

func _on_cheesearea_body_exited(body: Node2D) -> void:
	if body.is_in_group('burger'):
		is_inside_droppable =false
