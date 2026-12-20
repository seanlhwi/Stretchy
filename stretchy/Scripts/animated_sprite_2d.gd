extends AnimatedSprite2D
@onready var animated_sprite: AnimatedSprite2D = $"."

#func _ready():
	#if !Input.is_action_just_pressed("Spacebar"):
		#animated_sprite.play("idle")

func animation():
	if Input.is_action_just_pressed("Spacebar"):
		animated_sprite.stop()
		animated_sprite.set_frame_and_progress(0, 0.0)
		animated_sprite.play("pudding")
		

func _physics_process(_delta):
	animation()
	
