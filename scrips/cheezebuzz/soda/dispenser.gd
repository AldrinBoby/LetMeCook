extends Node2D
@onready var pouring: AudioStreamPlayer2D = $dispenser/pouring
@onready var click: AudioStreamPlayer = $dispenser/click


@onready var on_c: Sprite2D = $dispenser/cola_b/on_c
@onready var on_f: Sprite2D = $dispenser/fanta_b/on_f
@onready var on_s: Sprite2D = $dispenser/sprite_b/on_s

@onready var colaf: Sprite2D = $dispenser/colaf
@onready var fantaf: Sprite2D = $dispenser/fantaf
@onready var spritef: Sprite2D = $dispenser/spritef

@onready var cola_b: TextureButton = $dispenser/cola_b
@onready var fanta_b: TextureButton = $dispenser/fanta_b
@onready var sprite_b: TextureButton = $dispenser/sprite_b


func _on_cola_toggled(toggled_on: bool) -> void:
	if toggled_on:
		click.play()
		pouring.playing=true
		on_c.show()
		colaf.show()
		await get_tree().create_timer(5).timeout
		Global.cola_full=true
		pouring.playing=false
		on_c.hide()
		colaf.hide()
		cola_b.button_pressed=false
	else:
		click.play()
		pouring.playing=false
		on_c.hide()
		colaf.hide()


func _on_fanta_toggled(toggled_on: bool) -> void:
	if toggled_on:
		click.play()
		pouring.playing=true
		on_f.show()
		fantaf.show()
		await get_tree().create_timer(5).timeout
		Global.fanta_full=true
		pouring.playing=false
		on_f.hide()
		fantaf.hide()
		fanta_b.button_pressed=false
	else:
		click.play()
		pouring.playing=false
		on_f.hide()
		fantaf.hide()

func _on_sprite_toggled(toggled_on: bool) -> void:
	if toggled_on:
		click.play()
		pouring.playing=true
		on_s.show()
		spritef.show()
		await get_tree().create_timer(5).timeout
		Global.sprite_full=true
		pouring.playing=false
		on_s.hide()
		spritef.hide()
		sprite_b.button_pressed=false
	else:
		click.play()
		pouring.playing=false
		on_s.hide()
		spritef.hide()
