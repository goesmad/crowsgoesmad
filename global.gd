extends Node

var score = 0

@onready var score_value_sprites = [
	get_node("/root/Scene/Canvas/Wrap/AreaFloor/Left/Score/Value/1"),
	get_node("/root/Scene/Canvas/Wrap/AreaFloor/Left/Score/Value/2"),
	get_node("/root/Scene/Canvas/Wrap/AreaFloor/Left/Score/Value/3"),
	get_node("/root/Scene/Canvas/Wrap/AreaFloor/Left/Score/Value/4"),
]

var floor_y = 0

var timer_ms_now = 0
var timer_tick_every_ms = 100


func score_add(value):
	score += value
	
	var string = str(score)
	var i = 0
	for letter in string:
		score_value_sprites[i].frame = int(letter)
		score_value_sprites[i].visible = true
		i += 1


func update(delta):
	Crows.update(delta)
	
	# 
	timer_ms_now += delta * 1000
	if timer_ms_now >= timer_tick_every_ms:
		timer_ms_now -= timer_tick_every_ms
		
		score_add(1)
		Crows.try_to_spawn()
		Crows.try_to_animate()
		Plants.try_to_animate()

