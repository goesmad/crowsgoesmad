extends Node

var timer_animate = 0
var timer_animate_every = 2

@onready var plants_sprite = get_node("/root/Scene/Canvas/Wrap/AreaFloor/TopCenter/Plants/Sprite2D")


func try_to_animate():
	timer_animate += 1
	if timer_animate >= timer_animate_every:
		timer_animate = 0
		animate()


func animate():
	plants_sprite.flip_h = !plants_sprite.flip_h


func grow():
	plants_sprite.frame += 1

