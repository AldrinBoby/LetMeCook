extends Node2D

@onready var customer: Sprite2D = $customer


@export var customers_side:Array[Texture2D]
@export var customers_front:Array[Texture2D]

var customer_no
func _ready() -> void:
	customer_no=randi_range(0,3)
	customer.texture=customers_side[customer_no]
	await  get_tree().create_timer(1).timeout
	customer.texture=customers_front[customer_no]


func _process(delta: float) -> void:
	pass
