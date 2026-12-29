extends Node2D


func _on_Viewport_resized():
	Screen.on_resize()


func _input(event):
	if event is InputEventMouseMotion:
		Player.update_pos()
		Scarecrow.update_dir()
	
	if event.is_action_pressed("gm_click"):
		Player.update_pos()
		Scarecrow.update_dir()
		Player.try_to_shoot()


func _process(delta):
	Global.update(delta)

