extends Node2D

@onready var bun_1: Sprite2D = $order/bun1/bun1
@onready var bun_1_pos: Marker2D = $order/bun1pos
@onready var bun_2: Sprite2D = $order/bun2/bun2
@onready var bun_2_pos: Marker2D = $order/bun2pos

@onready var order: Node2D = $order
@onready var food_pos: Marker2D = $order/foodPos
@onready var lettucepos: Marker2D = $order/lettucepos
@onready var tomatopos: Marker2D = $order/tomatopos
@onready var pattypos: Marker2D = $order/pattypos
@onready var orderpos: Marker2D = $orderpos

@onready var pattya: AnimatedSprite2D = $"pan,gas/pan/patty"
@onready var frying_sfx: AudioStreamPlayer2D = $"pan,gas/pan/frying_sfx"
@onready var cooked: AnimationPlayer = $"pan,gas/pan/cooked"

@onready var plate = get_node("order")

@onready var lettuce: Node2D = $order/lettuce
@onready var patty: Node2D = $order/patty
@onready var cheese: Node2D = $order/cheese
@onready var tomato: Node2D = $order/tomato
@onready var soda: Node2D = $order/soda


var in_plate_cheese:=false
var in_plate_lettuce:=false
var in_plate_tomato:=false
var draggable
var offset
var pan_free:=true
var patty_cooked:=false
var in_plate_patty:=false

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_released("left_click") and in_plate_cheese:
		in_plate_cheese = false
		for cheese in get_tree().get_nodes_in_group("cheese"):
			var move = cheese.create_tween()
			move.tween_property(cheese,"global_position",food_pos.global_position,0.1)
		Global.cburger.cheese += 1
	
	if Input.is_action_just_released("left_click") and in_plate_lettuce:
		in_plate_lettuce = false
		for lettuce in get_tree().get_nodes_in_group("lettuce"):
			var movel = lettuce.create_tween()
			movel.tween_property(lettuce,"global_position",lettucepos.global_position,0.1)
		Global.cburger.lettuce += 1


	if Input.is_action_just_released("left_click") and in_plate_tomato:
		in_plate_lettuce = false
		for tomato in get_tree().get_nodes_in_group("tomato"):
			var movet = tomato.create_tween()
			movet.tween_property(tomato,"global_position",tomatopos.global_position,0.1)
		Global.cburger.tomato += 1
	
	if Input.is_action_just_released("left_click") and in_plate_patty:
		in_plate_patty= false
		for patty in get_tree().get_nodes_in_group("patty"):
			var movep = patty.create_tween()
			movep.tween_property(patty,"global_position",pattypos.global_position,0.1)
		Global.cburger.patty+=1

	if draggable:
		if Input.is_action_just_pressed("left_click") and draggable:
			offset = order.global_position - get_global_mouse_position()
			Global.is_dragging=true
			
		if Input.is_action_pressed("left_click") and Global.is_dragging:
			order.global_position = get_global_mouse_position() + offset
		elif  Input.is_action_just_released("left_click"):
			Global.is_dragging = false
			draggable = true
	if patty_cooked and Input.is_action_just_pressed("left_click"):
		patty_cooked=false
		pattya.hide()
func _on_plate_area_entered(area: Area2D) -> void:
	if area.is_in_group("cheese"):
		in_plate_cheese=true
	if area.is_in_group("lettuce"):
		in_plate_lettuce=true
	if area.is_in_group("tomato"):
		in_plate_tomato=true
	if area.get_parent().is_in_group("patty"):
		in_plate_patty=true
	
func _on_bun_pressed() -> void:
	bun_1.global_position=bun_1_pos.global_position
	bun_2.global_position=bun_2_pos.global_position
	Global.cburger.buns=true
func _on_plate_mouse_entered() -> void:
	if not Global.is_dragging:
		draggable=true

func _on_plate_mouse_exited() -> void:
	if not Global.is_dragging:
		draggable=false

func _on_patty_tray_pressed() -> void:
	if pan_free:
		Global.patty_burned = false
		pattya.show()
		cooked.play("RESET")
		pattya.play("burn")
		frying_sfx.playing=1
		await get_tree().create_timer(1).timeout
		pattya.play("idle")
		frying_sfx.playing=0	
		patty_cooked=true
		if patty_cooked:
			cooked.play("cooked")
		Global.patty_cooked = true
		await get_tree().create_timer(8).timeout
		cooked.play("burned")
		Global.patty_burned = true

func _on_reset_plate_pressed() -> void:
	reset_food()
	
func reset_food():
	for cheese1 in cheese.get_children():
		cheese1.queue_free()
	for lettuce1 in lettuce.get_children():
		lettuce1.queue_free()
	for tomato1 in tomato.get_children():
		tomato1.queue_free()
	for patty1 in patty.get_children():
		patty1.queue_free()
	for soda1 in soda.get_children():
		soda1.queue_free()
	bun_1.position=Vector2(10000,10000)
	bun_2.position=Vector2(10000,10000)
	order.global_position=orderpos.global_position
	Global.cburger = Global.burger.new()
