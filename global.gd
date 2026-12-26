extends Node

class burger:
	var cheese:int=0
	var tomato:int=0
	var lettuce:int=0
	var buns:bool=false
	var patty:int=0

var cburger =burger.new()
var is_dragging = false
var patty_cooked := false
var patty_burned := false

var cola_full:=false
var fanta_full:=false
var sprite_full:=false

var one_loc:=true
var two_loc:=true
var three_loc:=true
var four_loc:=true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
