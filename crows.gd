extends Node

var timer_spawn = 0
var timer_spawn_every = 20

var timer_animate = 0
var timer_animate_every = 1

var container = []
@onready var crow_node = get_node("/root/Scene/Canvas/Crow")
var crow_w = 0
var crow_h = 0


func die(crow):
	crow.dead = true
	Global.score_add(100)
	Plants.grow()


func try_to_spawn():
	timer_spawn += 1
	if timer_spawn >= timer_spawn_every:
		timer_spawn = 0
		spawn()
	

func spawn():
	print(crow_node.z_as_relative)
	print(crow_node.get_z_index())
	
	var crow = crow_node.duplicate()
	crow.position = Vector2(randf_range(0, Screen.w) - Screen.w_half, -50)
	
	crow_node.z_as_relative = false
	crow_node.set_z_index(500)
	
	add_child(crow)
	container.append(crow)
	
	# print(crow.z_as_relative)
	# print(crow.get_z_index())


func try_to_animate():
	timer_animate += 1
	if timer_animate >= timer_animate_every:
		timer_animate = 0
		animate()


func animate():
	for crow in container:
		if (crow.animation_dir == 1 and crow.frame >= 5) or (crow.animation_dir == -1 and crow.frame <= 0):
			crow.animation_dir *= -1
		
		crow.frame += crow.animation_dir
		crow.sprite.frame_coords.x = crow.frame


func update(delta):
	for crow in container:
		var this_speed = crow.speed * 100 * delta
		
		# Is not eating (not reached the floor alive)
		if !crow.eating:
			
			# Is alive
			if !crow.dead:
					
				# Reached the floor level
				if crow.y >= Global.floor_y - crow_h:
					crow.sprite.frame_coords.y = 2 # Eating
					
					# Set y to floor level
					crow.y = Global.floor_y - crow_h
					crow.position.y = round(crow.y)
					crow.eating = true
					
				# Still flying
				else:
					
					# Flying left
					if crow.dir == 0:
						crow.x -= this_speed
						crow.sprite.frame_coords.y = 0 # Flying left
						
					# Flying right
					else:
						crow.x += this_speed
						crow.sprite.frame_coords.y = 1 # Flying right
						
					# Flying down
					crow.y += this_speed
					
					# Update position
					crow.position.x = round(crow.x + Screen.w_half)
					crow.position.y = round(crow.y)
					
					# Change dir if reached viewport border
					if (crow.dir == 0 and crow.position.x < Screen.margin) or (crow.dir == 1 and crow.position.x > Screen.w - Screen.margin):
						crow.dir = int(!crow.dir)
					
					
			# Is dead
			else:
					
				# Reached the floor level
				if crow.y >= Global.floor_y - crow_h:
					crow.sprite.frame_coords.y = 5 # Dead & fallen down
					
					# Set y to floor level
					crow.y = Global.floor_y - crow_h
					crow.position.y = round(crow.y)
					
				# Falling down
				else:
					crow.sprite.frame_coords.y = 4 # Falling down
						
					# Flying down
					crow.y += this_speed * 6
					
					# Update position
					crow.position.y = round(crow.y)
				
				
		# Crow already on the floor & eating
		# else:
			# Eating the plants - if all eaten then game over
			# More the plants more the time needed to loose

