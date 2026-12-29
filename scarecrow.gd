extends Node

var sprite
var state = "idle"

func _ready():
	sprite = get_node("/root/Scene/Canvas/Wrap/AreaFloor/TopCenter/Scarecrow/Sprite2D")


# Update Scarecrow looking direction based on user x, y
func update_dir():
	if (state == "idle"):
		if Player.x < Screen.w_half:
			sprite.frame = 0
		else:
			sprite.frame = 1
			
	else:
		# Bottom half of the viewport
		if Player.y > Screen.h_half:
			if Player.x < Screen.w_half:
				sprite.frame = 2
			else:
				sprite.frame = 3
		
		# Top half of the viewport
		else:
			if Player.x < Screen.w_half:
				sprite.frame = 4
			else:
				sprite.frame = 5

