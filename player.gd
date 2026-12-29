extends Node2D

var x = 0
var y = 0
var ammo = 5
var score = 0


func update_pos():
	var mouse_pos = get_global_mouse_position()
	x = mouse_pos[0]
	y = mouse_pos[1]


func try_to_shoot():
	Scarecrow.state = "aiming"
	shoot()


func shoot():
	for crow in Crows.container:
		if crow.dead or crow.eating:
			continue

		# Get the mouse position in local coordinates of the crow node
		var click = crow.to_local(Vector2(x, y))
		var local_x = round(click[0])
		var local_y = round(click[1])
		
		# Check collision
		if abs(local_x) <= Crows.crow_w / 2:
			if abs(local_y) <= Crows.crow_h / 2:
				Crows.die(crow)

