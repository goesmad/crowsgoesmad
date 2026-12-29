extends Area2D

var timer_i = 0
var timer_interval = 5

var sprite
var frame = 0
var animation_dir = 1 # -1 or 1 (sprite animation)
var x = 0
var y = 0
var speed = .5
var dir = round(randf_range(0, 1)) # 0 or 1 (flying direction)
var dead = false
var eating = false

func _ready():
	sprite = get_node("Sprite2D")
	
	var crow_size = get_node("CollisionShape2D").shape.extents
	Crows.crow_w = round(crow_size[0])
	Crows.crow_h = round(crow_size[1])
	
	x = round(position.x)
	y = round(position.y)

