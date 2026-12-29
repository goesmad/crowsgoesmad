extends Node

var size = [0, 0]
var w = 0
var h = 0
var w_half = 0
var h_half = 0
var margin = 40

func _ready():
	on_resize()


func on_resize():
	size = get_viewport().size
	w = size[0]
	h = size[1]
	w_half = round(size[0] / 2)
	h_half = round(size[1] / 2)
	
	# Update floor y coordinate (pixels from top of the screen)
	var floor_node = get_node("/root/Scene/Canvas/Wrap/AreaFloor/TopCenter/Floor/CollisionShape2D")
	Global.floor_y = round(h - (floor_node.position[1] + floor_node.shape.extents[1]))

