extends Area2D

@onready var timer: Timer = $Timer

var clicks: int = 0
#var y.velocity = 0
#var friction = 100

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT or Input.is_action_just_pressed("space"):
		clicks+= 1
		print("clicks")
	
	
	
	#timer.start()
		#if timer < 3.0:
			#input events = clicks
			#
		#if timer = 0:
			#y velocity = -10 x clicks - friction
			
