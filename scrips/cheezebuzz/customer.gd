extends Node2D

@onready var customer: Sprite2D = $customer

@onready var _1: Marker2D = $"customerpos/1"
@onready var _2: Marker2D = $"customerpos/2"
@onready var _3: Marker2D = $"customerpos/3"
@onready var _4: Marker2D = $"customerpos/4"

@export var customers_side:Array[Texture2D]
@export var customers_front:Array[Texture2D]

var level:int=1
var pos 
var customer_no
var rand_lvl
func _ready() -> void:
	var rand_f = randf()
	match level:
		1:
			if rand_f<0.1:
				rand_lvl= randi_range(5,10) 
			elif 0.1<rand_f>0.4:
				rand_lvl= randi_range(3,4)
			else:
				randi_range(1,2)
	customer_no=randi_range(0,3)
	customer.texture=customers_side[customer_no]
	pos = randi_range(1,4)
	match pos:
		1:
			if Global.one_loc:
				pos= _1.global_position
				Global.one_loc=false
		2:
			if Global.two_loc:
				pos=_2.global_position
				Global.two_loc=false
		3:
			if Global.three_loc:
				pos=_3.global_position
				Global.three_loc=false
		4:
			if Global.four_loc:
				pos=_4.global_position
				Global.four_loc=false
	var move = create_tween()
	move.tween_property(customer,"global_position",pos,4)
	await move.finished
	customer.texture=customers_front[customer_no]
func _process(delta: float) -> void:
	if typeof(pos) != TYPE_VECTOR2:
		queue_free()
